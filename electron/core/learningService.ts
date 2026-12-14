import Database from 'better-sqlite3';
import { LearningMaterial, ModuleType, QuestionItem, QuestionOption } from './types';

interface QuestionRow {
  id: string;
  dataset_id: string;
  module: ModuleType;
  topic_or_part: string;
  passage_id: string | null;
  passage_title: string | null;
  passage_content: string | null;
  passage_audio_path: string | null;
  passage_image_path: string | null;
  question_text: string;
  options_json: string;
  correct_key: string;
  explanation: string;
  is_critical: number;
  image_path: string | null;
  audio_path: string | null;
  listening_group_id: string | null;
  listening_transcript: string | null;
  order_in_passage: number;
  is_bookmarked: number;
}

export function mapQuestionRow(row: QuestionRow): QuestionItem {
  let options: QuestionOption[] = [];
  try {
    options = JSON.parse(row.options_json) as QuestionOption[];
  } catch {
    options = [];
  }
  return {
    id: row.id,
    datasetId: row.dataset_id,
    module: row.module,
    topicOrPart: row.topic_or_part,
    passageId: row.passage_id,
    passageTitle: row.passage_title,
    passageContent: row.passage_content,
    passageAudioPath: row.passage_audio_path,
    passageImagePath: row.passage_image_path,
    questionText: row.question_text,
    options,
    correctKey: row.correct_key,
    explanation: row.explanation,
    isCritical: row.is_critical === 1,
    imagePath: row.image_path,
    audioPath: row.audio_path,
    listeningGroupId: row.listening_group_id,
    listeningTranscript: row.listening_transcript,
    orderInPassage: row.order_in_passage,
    isBookmarked: row.is_bookmarked === 1,
  };
}

export function getLearningMaterials(
  db: Database.Database,
  module: ModuleType,
  topicOrPart?: string
): LearningMaterial[] {
  const params: unknown[] = [module];
  let topicClause = '';
  if (topicOrPart) {
    topicClause = 'AND m.topic_or_part = ?';
    params.push(topicOrPart);
  }

  const rows = db
    .prepare(
      `SELECT m.id, m.dataset_id, m.module, m.topic_or_part, m.title, m.content_text, m.media_paths_json, m.sort_order
       FROM learning_materials m
       JOIN datasets d ON d.id = m.dataset_id
       WHERE m.module = ? AND d.status = 'active' ${topicClause}
       ORDER BY m.sort_order ASC, m.title ASC`
    )
    .all(...params) as Array<{
    id: string;
    dataset_id: string;
    module: ModuleType;
    topic_or_part: string;
    title: string;
    content_text: string;
    media_paths_json: string;
    sort_order: number;
  }>;

  return rows.map((r) => ({
    id: r.id,
    datasetId: r.dataset_id,
    module: r.module,
    topicOrPart: r.topic_or_part,
    title: r.title,
    contentText: r.content_text,
    mediaPaths: JSON.parse(r.media_paths_json || '[]') as string[],
    sortOrder: r.sort_order,
  }));
}

export function getActiveQuestions(
  db: Database.Database,
  module: ModuleType,
  filters?: { topicOrPart?: string; bookmarkedOnly?: boolean; incorrectOnly?: boolean }
): QuestionItem[] {
  const params: unknown[] = [module];
  const clauses: string[] = ["q.module = ? AND d.status = 'active'"];

  if (filters?.topicOrPart) {
    clauses.push('q.topic_or_part = ?');
    params.push(filters.topicOrPart);
  }
  if (filters?.bookmarkedOnly) {
    clauses.push('b.question_id IS NOT NULL');
  }
  if (filters?.incorrectOnly) {
    clauses.push("mb.question_id IS NOT NULL AND mb.review_status != 'resolved'");
  }

  const rows = db
    .prepare(
      `SELECT q.id, q.dataset_id, q.module, q.topic_or_part, q.passage_id,
              p.title as passage_title, p.content_text as passage_content,
              p.audio_path as passage_audio_path, p.image_path as passage_image_path,
              q.question_text, q.options_json, q.correct_key, q.explanation,
              q.is_critical, q.image_path, q.audio_path, q.listening_group_id,
              q.listening_transcript, q.order_in_passage,
              CASE WHEN b.question_id IS NOT NULL THEN 1 ELSE 0 END as is_bookmarked
       FROM questions q
       JOIN datasets d ON d.id = q.dataset_id
       LEFT JOIN passages p ON p.id = q.passage_id
       LEFT JOIN bookmarks b ON b.question_id = q.id
       LEFT JOIN mistake_book mb ON mb.question_id = q.id
       WHERE ${clauses.join(' AND ')}
       ORDER BY q.topic_or_part ASC, q.passage_id ASC, q.order_in_passage ASC, q.id ASC`
    )
    .all(...params) as QuestionRow[];

  return rows.map(mapQuestionRow);
}

export function toggleBookmark(db: Database.Database, questionId: string): boolean {
  const existing = db
    .prepare('SELECT question_id FROM bookmarks WHERE question_id = ?')
    .get(questionId);
  if (existing) {
    db.prepare('DELETE FROM bookmarks WHERE question_id = ?').run(questionId);
    return false;
  }
  db.prepare('INSERT INTO bookmarks (question_id, created_at) VALUES (?, ?)').run(
    questionId,
    Date.now()
  );
  return true;
}
