-- 001_init.sql: Khởi tạo cấu trúc cơ sở dữ liệu StudyDesk

CREATE TABLE IF NOT EXISTS schema_migrations (
  version TEXT PRIMARY KEY,
  applied_at INTEGER NOT NULL
);

-- 1. Quản lý Dataset & Quy tắc thi
CREATE TABLE IF NOT EXISTS datasets (
  id TEXT PRIMARY KEY,
  name TEXT NOT NULL,
  module TEXT NOT NULL CHECK (module IN ('a1', 'toeic')),
  source TEXT NOT NULL,
  version TEXT NOT NULL,
  publication_date TEXT,
  import_date INTEGER NOT NULL,
  license_info TEXT,
  format_version TEXT NOT NULL DEFAULT '1.0',
  status TEXT NOT NULL CHECK (status IN ('draft', 'active', 'archived')) DEFAULT 'draft',
  is_sample INTEGER NOT NULL DEFAULT 0
);

CREATE TABLE IF NOT EXISTS exam_rules (
  id TEXT PRIMARY KEY,
  module TEXT NOT NULL CHECK (module IN ('a1', 'toeic')),
  name TEXT NOT NULL,
  version TEXT NOT NULL,
  is_active INTEGER NOT NULL DEFAULT 1,
  config_json TEXT NOT NULL,
  created_at INTEGER NOT NULL
);

CREATE TABLE IF NOT EXISTS toeic_score_tables (
  id TEXT PRIMARY KEY,
  name TEXT NOT NULL,
  version TEXT NOT NULL,
  source TEXT NOT NULL,
  is_active INTEGER NOT NULL DEFAULT 0,
  listening_map_json TEXT NOT NULL,
  reading_map_json TEXT NOT NULL,
  created_at INTEGER NOT NULL
);

-- 2. Tài liệu học tập, Đoạn văn & Câu hỏi
CREATE TABLE IF NOT EXISTS learning_materials (
  id TEXT PRIMARY KEY,
  dataset_id TEXT NOT NULL,
  module TEXT NOT NULL CHECK (module IN ('a1', 'toeic')),
  topic_or_part TEXT NOT NULL,
  title TEXT NOT NULL,
  content_text TEXT NOT NULL,
  media_paths_json TEXT NOT NULL DEFAULT '[]',
  sort_order INTEGER NOT NULL DEFAULT 0,
  FOREIGN KEY (dataset_id) REFERENCES datasets(id) ON DELETE CASCADE
);

CREATE TABLE IF NOT EXISTS passages (
  id TEXT PRIMARY KEY,
  dataset_id TEXT NOT NULL,
  module TEXT NOT NULL CHECK (module IN ('a1', 'toeic')),
  part TEXT NOT NULL,
  title TEXT,
  content_text TEXT,
  audio_path TEXT,
  image_path TEXT,
  FOREIGN KEY (dataset_id) REFERENCES datasets(id) ON DELETE CASCADE
);

CREATE TABLE IF NOT EXISTS questions (
  id TEXT PRIMARY KEY,
  dataset_id TEXT NOT NULL,
  module TEXT NOT NULL CHECK (module IN ('a1', 'toeic')),
  topic_or_part TEXT NOT NULL,
  passage_id TEXT,
  question_text TEXT NOT NULL,
  options_json TEXT NOT NULL,
  correct_key TEXT NOT NULL,
  explanation TEXT NOT NULL DEFAULT '',
  is_critical INTEGER NOT NULL DEFAULT 0,
  image_path TEXT,
  audio_path TEXT,
  order_in_passage INTEGER NOT NULL DEFAULT 0,
  FOREIGN KEY (dataset_id) REFERENCES datasets(id) ON DELETE CASCADE,
  FOREIGN KEY (passage_id) REFERENCES passages(id) ON DELETE SET NULL
);

CREATE INDEX IF NOT EXISTS idx_questions_module_topic ON questions(module, topic_or_part);
CREATE INDEX IF NOT EXISTS idx_questions_dataset ON questions(dataset_id);

CREATE TABLE IF NOT EXISTS bookmarks (
  question_id TEXT PRIMARY KEY,
  created_at INTEGER NOT NULL,
  FOREIGN KEY (question_id) REFERENCES questions(id) ON DELETE CASCADE
);

-- 3. Lịch sử Luyện tập & Thi thử (Bất biến)
CREATE TABLE IF NOT EXISTS practice_attempts (
  id TEXT PRIMARY KEY,
  module TEXT NOT NULL CHECK (module IN ('a1', 'toeic')),
  question_id TEXT NOT NULL,
  dataset_id TEXT NOT NULL,
  selected_key TEXT NOT NULL,
  is_correct INTEGER NOT NULL,
  attempted_at INTEGER NOT NULL
);

CREATE INDEX IF NOT EXISTS idx_practice_module_time ON practice_attempts(module, attempted_at);

CREATE TABLE IF NOT EXISTS exam_sessions (
  id TEXT PRIMARY KEY,
  module TEXT NOT NULL CHECK (module IN ('a1', 'toeic')),
  mode TEXT NOT NULL CHECK (mode IN ('official', 'custom')),
  status TEXT NOT NULL CHECK (status IN ('in_progress', 'completed')),
  dataset_id TEXT NOT NULL,
  dataset_version TEXT NOT NULL,
  exam_rule_id TEXT,
  exam_rule_version TEXT,
  config_json TEXT NOT NULL,
  started_at INTEGER NOT NULL,
  expires_at INTEGER NOT NULL,
  current_section TEXT,
  section_started_at INTEGER,
  section_expires_at INTEGER,
  current_question_index INTEGER NOT NULL DEFAULT 0,
  completed_at INTEGER,
  raw_score INTEGER,
  listening_raw_score INTEGER,
  reading_raw_score INTEGER,
  estimated_score_json TEXT,
  passed INTEGER
);

CREATE INDEX IF NOT EXISTS idx_exam_sessions_status ON exam_sessions(status);
CREATE INDEX IF NOT EXISTS idx_exam_sessions_module_time ON exam_sessions(module, started_at);

CREATE TABLE IF NOT EXISTS exam_session_questions (
  id TEXT PRIMARY KEY,
  session_id TEXT NOT NULL,
  question_index INTEGER NOT NULL,
  question_id TEXT NOT NULL,
  question_snapshot_json TEXT NOT NULL,
  selected_key TEXT,
  is_marked_review INTEGER NOT NULL DEFAULT 0,
  is_correct INTEGER,
  answered_at INTEGER,
  FOREIGN KEY (session_id) REFERENCES exam_sessions(id) ON DELETE CASCADE
);

CREATE INDEX IF NOT EXISTS idx_exam_questions_session ON exam_session_questions(session_id, question_index);

-- 4. Sổ tay lỗi sai (Mistake Book dùng chung A1 & TOEIC)
CREATE TABLE IF NOT EXISTS mistake_book (
  id TEXT PRIMARY KEY,
  question_id TEXT NOT NULL UNIQUE,
  module TEXT NOT NULL CHECK (module IN ('a1', 'toeic')),
  topic_or_part TEXT NOT NULL,
  dataset_id TEXT NOT NULL,
  error_count INTEGER NOT NULL DEFAULT 1,
  last_wrong_at INTEGER NOT NULL,
  review_status TEXT NOT NULL CHECK (review_status IN ('unreviewed', 'reviewing', 'resolved')) DEFAULT 'unreviewed',
  last_reviewed_at INTEGER
);

CREATE INDEX IF NOT EXISTS idx_mistake_module_status ON mistake_book(module, review_status);

-- 5. Cài đặt & Sao lưu
CREATE TABLE IF NOT EXISTS app_settings (
  key TEXT PRIMARY KEY,
  value_json TEXT NOT NULL,
  updated_at INTEGER NOT NULL
);

CREATE TABLE IF NOT EXISTS backup_history (
  id TEXT PRIMARY KEY,
  file_path TEXT NOT NULL,
  backup_type TEXT NOT NULL CHECK (backup_type IN ('auto', 'manual')),
  schema_version TEXT NOT NULL,
  created_at INTEGER NOT NULL,
  size_bytes INTEGER NOT NULL
);
