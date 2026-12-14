import Database from 'better-sqlite3';
import crypto from 'node:crypto';
import { ModuleType } from './types';

export function recordMistake(
  db: Database.Database,
  params: {
    questionId: string;
    module: ModuleType;
    topicOrPart: string;
    datasetId: string;
    timestamp: number;
  }
): void {
  db.prepare(
    `INSERT INTO mistake_book (id, question_id, module, topic_or_part, dataset_id, error_count, last_wrong_at, review_status)
     VALUES (?, ?, ?, ?, ?, 1, ?, 'unreviewed')
     ON CONFLICT(question_id) DO UPDATE SET
       error_count = mistake_book.error_count + 1,
       last_wrong_at = excluded.last_wrong_at,
       review_status = CASE
         WHEN mistake_book.review_status = 'resolved' THEN 'unreviewed'
         ELSE mistake_book.review_status
       END`
  ).run(
    crypto.randomUUID(),
    params.questionId,
    params.module,
    params.topicOrPart,
    params.datasetId,
    params.timestamp
  );
}

export interface PracticeSubmitResult {
  attemptId: string;
  isCorrect: boolean;
  correctKey: string;
  explanation: string;
}

export function submitPracticeAnswer(
  db: Database.Database,
  questionId: string,
  selectedKey: string
): PracticeSubmitResult {
  const row = db
    .prepare(
      `SELECT id, dataset_id, module, topic_or_part, correct_key, explanation
       FROM questions WHERE id = ?`
    )
    .get(questionId) as
    | {
        id: string;
        dataset_id: string;
        module: ModuleType;
        topic_or_part: string;
        correct_key: string;
        explanation: string;
      }
    | undefined;

  if (!row) {
    throw new Error('Không tìm thấy câu hỏi.');
  }

  const now = Date.now();
  const isCorrect = selectedKey === row.correct_key;
  const attemptId = crypto.randomUUID();

  const tx = db.transaction(() => {
    db.prepare(
      `INSERT INTO practice_attempts (id, module, question_id, dataset_id, selected_key, is_correct, attempted_at)
       VALUES (?, ?, ?, ?, ?, ?, ?)`
    ).run(attemptId, row.module, row.id, row.dataset_id, selectedKey, isCorrect ? 1 : 0, now);

    if (!isCorrect) {
      recordMistake(db, {
        questionId: row.id,
        module: row.module,
        topicOrPart: row.topic_or_part,
        datasetId: row.dataset_id,
        timestamp: now,
      });
    }
  });

  tx();

  return {
    attemptId,
    isCorrect,
    correctKey: row.correct_key,
    explanation: row.explanation,
  };
}
