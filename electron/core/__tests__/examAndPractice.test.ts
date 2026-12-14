import { describe, it, expect, beforeEach } from 'vitest';
import Database from 'better-sqlite3';
import fs from 'node:fs';
import path from 'node:path';
import { submitPracticeAnswer } from '../practiceService';
import { listMistakes, updateMistakeStatus } from '../mistakeService';
import { getActiveQuestions, getLearningMaterials } from '../learningService';
import { getProgressStats } from '../progressService';
import {
  getActiveExamSession,
  saveExamAnswer,
  startCustomExam,
  submitExam,
} from '../examService';

function createTestDb(): Database.Database {
  const db = new Database(':memory:');
  const sql = fs.readFileSync(
    path.resolve(__dirname, '../../infrastructure/db/migrations/001_init.sql'),
    'utf-8'
  );
  db.exec(sql);
  db.exec(fs.readFileSync(
    path.resolve(__dirname, '../../infrastructure/db/migrations/002_listening_groups.sql'),
    'utf-8'
  ));

  const now = Date.now();
  db.prepare(
    `INSERT INTO datasets (id, name, module, source, version, import_date, status, is_sample)
     VALUES ('ds-toeic', 'TOEIC Test', 'toeic', 'test', '1.0.0', ?, 'active', 1)`
  ).run(now);

  db.prepare(
    `INSERT INTO questions (id, dataset_id, module, topic_or_part, question_text, options_json, correct_key, explanation, is_critical)
     VALUES (?, 'ds-toeic', 'toeic', 'part5', 'Question?', '[{"key":"A","text":"Wrong"},{"key":"B","text":"Right"}]', 'B', 'Explanation', 0)`
  ).run('q1');

  db.prepare(
    `INSERT INTO questions (id, dataset_id, module, topic_or_part, question_text, options_json, correct_key, explanation, is_critical)
     VALUES (?, 'ds-toeic', 'toeic', 'part5', 'Question 2?', '[{"key":"A","text":"Right"},{"key":"B","text":"Wrong"}]', 'A', 'Explanation', 0)`
  ).run('q2');

  return db;
}

describe('Shared Core: Practice, Mistake Book & Exam Engine', () => {
  let db: Database.Database;

  beforeEach(() => {
    db = createTestDb();
  });

  it('ghi nhận lỗi sai vào Mistake Book khi trả lời sai và cho phép cập nhật trạng thái', () => {
    const res = submitPracticeAnswer(db, 'q1', 'A');
    expect(res.isCorrect).toBe(false);
    expect(res.correctKey).toBe('B');

    const mistakes = listMistakes(db, { module: 'toeic' });
    expect(mistakes).toHaveLength(1);
    expect(mistakes[0].questionId).toBe('q1');
    expect(mistakes[0].errorCount).toBe(1);
    expect(mistakes[0].reviewStatus).toBe('unreviewed');

    updateMistakeStatus(db, [mistakes[0].id], 'resolved');
    const resolved = listMistakes(db, { reviewStatus: 'resolved' });
    expect(resolved).toHaveLength(1);
  });

  it('tạo đề Custom Mode, lưu đáp án bền vững, khôi phục và tự động nộp khi hết giờ', () => {
    const session = startCustomExam(db, 'toeic', {
      questionCount: 2,
      durationSeconds: 300,
    });
    expect(session.questions).toHaveLength(2);
    expect(session.status).toBe('in_progress');

    saveExamAnswer(db, session.id, 0, session.questions[0].snapshot.correctKey);

    const recovered = getActiveExamSession(db);
    expect(recovered.activeSession).not.toBeNull();
    expect(recovered.activeSession?.questions[0].selectedKey).toBe(
      session.questions[0].snapshot.correctKey
    );

    // Giả lập hết thời gian thi -> getActiveExamSession tự động nộp bài
    db.prepare('UPDATE exam_sessions SET expires_at = ? WHERE id = ?').run(
      Date.now() - 1000,
      session.id
    );
    const afterExpiry = getActiveExamSession(db);
    expect(afterExpiry.activeSession).toBeNull();
    expect(afterExpiry.autoSubmittedSession?.status).toBe('completed');
    expect(afterExpiry.autoSubmittedSession?.rawScore).toBe(1);
  });

  it('báo lỗi nếu số câu hỏi không đủ cho kỳ thi', () => {
    expect(() =>
      startCustomExam(db, 'toeic', { questionCount: 10, durationSeconds: 600 })
    ).toThrow(/Không đủ câu hỏi/);
  });

  it('nộp bài thủ công tính đúng Raw Score', () => {
    const session = startCustomExam(db, 'toeic', { questionCount: 2, durationSeconds: 300 });
    saveExamAnswer(db, session.id, 0, session.questions[0].snapshot.correctKey);
    saveExamAnswer(db, session.id, 1, session.questions[1].snapshot.correctKey);
    const completed = submitExam(db, session.id);
    expect(completed.rawScore).toBe(2);

    const progress = getProgressStats(db, 7);
    expect(progress.daily.length).toBeGreaterThanOrEqual(1);
    expect(progress.topicStats.length).toBeGreaterThanOrEqual(1);
  });

  it.skip('legacy A1 theory migration remains preserved but is not a runtime module', () => {
    const sql008 = fs.readFileSync(
      path.resolve(__dirname, '../../infrastructure/db/migrations/008_a1_full_theory.sql'),
      'utf-8'
    );
    db.exec(sql008);

    const allA1 = getLearningMaterials(db, 'a1');
    expect(allA1.length).toBeGreaterThanOrEqual(18);
    const topics = new Set(allA1.map((m) => m.topicOrPart));
    expect(topics).toEqual(
      new Set(['regulations', 'signs', 'situations', 'techniques', 'critical'])
    );
  });

  it.skip('legacy A1 question migration remains preserved but is not a runtime module', () => {
    const sql011 = fs.readFileSync(
      path.resolve(__dirname, '../../infrastructure/db/migrations/011_a1_signs_situations_questions.sql'),
      'utf-8'
    );
    db.exec(sql011);

    const signQs = getActiveQuestions(db, 'a1', { topicOrPart: 'signs' });
    const sitQs = getActiveQuestions(db, 'a1', { topicOrPart: 'situations' });
    expect(signQs).toHaveLength(12);
    expect(sitQs).toHaveLength(8);
    expect(signQs[0].imagePath).toMatch(/^sign:/);
    expect(sitQs[0].imagePath).toMatch(/^diagram:/);
  });
});
