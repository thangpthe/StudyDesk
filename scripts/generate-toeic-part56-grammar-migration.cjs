const Database = require('better-sqlite3');
const fs = require('node:fs');
const path = require('node:path');

const dbPath = process.argv[2];
if (!dbPath) throw new Error('Usage: node scripts/apply-toeic-part56-grammar.cjs <database-path>');

const db = new Database(dbPath);
const sql = fs.readFileSync(path.resolve(__dirname, '../electron/infrastructure/db/migrations/012_toeic_part56_grammar.sql'), 'utf8');
db.transaction(() => {
  db.exec(sql);
  db.prepare("INSERT OR IGNORE INTO schema_migrations (version, applied_at) VALUES ('012_toeic_part56_grammar', ?)").run(Date.now());
})();

const result = db.prepare("SELECT COUNT(*) AS materials FROM learning_materials WHERE module = 'toeic' AND topic_or_part = 'grammar'").get();
console.log(JSON.stringify(result, null, 2));
db.close();
