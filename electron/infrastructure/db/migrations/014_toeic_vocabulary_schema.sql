CREATE TABLE IF NOT EXISTS vocabulary_sources (
  id TEXT PRIMARY KEY,
  name TEXT NOT NULL,
  url TEXT NOT NULL,
  license TEXT NOT NULL,
  attribution TEXT NOT NULL,
  version TEXT NOT NULL,
  imported_at INTEGER NOT NULL
);

CREATE TABLE IF NOT EXISTS vocabulary_topics (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  slug TEXT NOT NULL UNIQUE,
  name TEXT NOT NULL,
  sort_order INTEGER NOT NULL UNIQUE
);

CREATE TABLE IF NOT EXISTS vocabulary_entries (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  source_id TEXT NOT NULL REFERENCES vocabulary_sources(id),
  word TEXT NOT NULL COLLATE NOCASE UNIQUE,
  ipa_uk TEXT NOT NULL,
  ipa_us TEXT NOT NULL,
  part_of_speech TEXT NOT NULL,
  english_meaning TEXT NOT NULL,
  vietnamese_meaning TEXT NOT NULL,
  topic_id INTEGER NOT NULL REFERENCES vocabulary_topics(id),
  sort_order INTEGER NOT NULL
);

CREATE TABLE IF NOT EXISTS vocabulary_examples (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  entry_id INTEGER NOT NULL REFERENCES vocabulary_entries(id) ON DELETE CASCADE,
  example_order INTEGER NOT NULL CHECK (example_order IN (1, 2)),
  english_text TEXT NOT NULL,
  vietnamese_text TEXT NOT NULL,
  UNIQUE(entry_id, example_order)
);

CREATE INDEX IF NOT EXISTS idx_vocabulary_entries_topic ON vocabulary_entries(topic_id, sort_order);
CREATE INDEX IF NOT EXISTS idx_vocabulary_entries_word ON vocabulary_entries(word);
