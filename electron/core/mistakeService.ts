import Database from 'better-sqlite3';
import { ModuleType, QuestionOption, ReviewStatus } from './types';

export interface MistakeEntry {
  id: string;
  questionId: string;
  module: ModuleType;
  topicOrPart: string;
  datasetId: string;
  errorCount: number;
  lastWrongAt: number;
  reviewStatus: ReviewStatus;
  lastReviewedAt: number | null;
  questionText: string;
  options: QuestionOption[];
  correctKey: string;
  explanation: string;
  isCritical: boolean;
}

export function listMistakes(
  db: Database.Database,
  filters?: {
    module?: ModuleType;
    topicOrPart?: string;
    reviewStatus?: ReviewStatus;
    sortBy?: 'recent' | 'frequency';
  }
): MistakeEntry[] {
  const clauses: string[] = ["mb.module = 'toeic'"];
  const params: unknown[] = [];

  if (filters?.module) {
    clauses.push('mb.module = ?');
    params.push(filters.module);
  }
  if (filters?.topicOrPart) {
    clauses.push('mb.topic_or_part = ?');
    params.push(filters.topicOrPart);
  }
  if (filters?.reviewStatus) {
    clauses.push('mb.review_status = ?');
    params.push(filters.reviewStatus);
  }

  const orderBy =
    filters?.sortBy === 'frequency'
      ? 'mb.error_count DESC, mb.last_wrong_at DESC'
      : 'mb.last_wrong_at DESC';

  const rows = db
    .prepare(
      `SELECT mb.id, mb.question_id, mb.module, mb.topic_or_part, mb.dataset_id,
              mb.error_count, mb.last_wrong_at, mb.review_status, mb.last_reviewed_at,
              q.question_text, q.options_json, q.correct_key, q.explanation, q.is_critical
       FROM mistake_book mb
       JOIN questions q ON q.id = mb.question_id
       WHERE ${clauses.join(' AND ')}
       ORDER BY ${orderBy}`
    )
    .all(...params) as Array<{
    id: string;
    question_id: string;
    module: ModuleType;
    topic_or_part: string;
    dataset_id: string;
    error_count: number;
    last_wrong_at: number;
    review_status: ReviewStatus;
    last_reviewed_at: number | null;
    question_text: string;
    options_json: string;
    correct_key: string;
    explanation: string;
    is_critical: number;
  }>;

  return rows.map((r) => ({
    id: r.id,
    questionId: r.question_id,
    module: r.module,
    topicOrPart: r.topic_or_part,
    datasetId: r.dataset_id,
    errorCount: r.error_count,
    lastWrongAt: r.last_wrong_at,
    reviewStatus: r.review_status,
    lastReviewedAt: r.last_reviewed_at,
    questionText: r.question_text,
    options: JSON.parse(r.options_json || '[]') as QuestionOption[],
    correctKey: r.correct_key,
    explanation: r.explanation,
    isCritical: r.is_critical === 1,
  }));
}

export function updateMistakeStatus(
  db: Database.Database,
  ids: string[],
  status: ReviewStatus
): number {
  if (ids.length === 0) return 0;
  const now = Date.now();
  const placeholders = ids.map(() => '?').join(',');
  const result = db
    .prepare(
      `UPDATE mistake_book
       SET review_status = ?, last_reviewed_at = ?
       WHERE id IN (${placeholders})`
    )
    .run(status, now, ...ids);
  return result.changes;
}
