const Database = require('better-sqlite3');
const fs = require('node:fs');
const path = require('node:path');

const dbPath = process.argv[2];
if (!dbPath) throw new Error('Usage: node scripts/apply-toeic-vocabulary-topics.cjs <database-path>');

const db = new Database(dbPath);
const sql = fs.readFileSync(path.resolve(__dirname, '../electron/infrastructure/db/migrations/004_toeic_vocabulary_topics.sql'), 'utf8');
db.transaction(() => {
  db.exec(sql);
  db.prepare("INSERT OR IGNORE INTO schema_migrations (version, applied_at) VALUES ('004_toeic_vocabulary_topics', ?)").run(Date.now());
})();

const result = db.prepare("SELECT id, title FROM learning_materials WHERE module = 'toeic' AND topic_or_part = 'vocabulary' ORDER BY sort_order").all();
console.log(JSON.stringify(result, null, 2));
db.close();
