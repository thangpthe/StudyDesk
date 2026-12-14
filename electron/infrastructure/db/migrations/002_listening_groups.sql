ALTER TABLE questions ADD COLUMN listening_group_id TEXT;
ALTER TABLE questions ADD COLUMN listening_transcript TEXT;

CREATE INDEX IF NOT EXISTS idx_questions_listening_group
  ON questions(dataset_id, listening_group_id);
