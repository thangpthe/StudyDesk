const Database = require('better-sqlite3');
const fs = require('node:fs');
const path = require('node:path');

const dbPath = process.argv[2];
if (!dbPath) throw new Error('Usage: node scripts/apply-toeic-vocabulary-2000.cjs <database-path>');

const db = new Database(dbPath);
const sql = fs.readFileSync(path.resolve(__dirname, '../electron/infrastructure/db/migrations/005_toeic_vocabulary_2000.sql'), 'utf8');
db.transaction(() => {
  db.exec(sql);
  db.prepare("INSERT OR IGNORE INTO schema_migrations (version, applied_at) VALUES ('005_toeic_vocabulary_2000', ?)").run(Date.now());
})();

const result = db.prepare("SELECT COUNT(*) AS materials, COALESCE(SUM(LENGTH(content_text) - LENGTH(REPLACE(content_text, '\\n', '')) + 1), 0) AS entries FROM learning_materials WHERE module = 'toeic' AND topic_or_part = 'vocabulary'").get();
console.log(JSON.stringify(result, null, 2));
db.close();
