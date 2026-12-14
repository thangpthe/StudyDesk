const Database = require('better-sqlite3');
const fs = require('node:fs');
const path = require('node:path');
const dbPath = process.argv[2];
const db = new Database(dbPath);
const sql = fs.readFileSync(path.resolve(__dirname, '../electron/infrastructure/db/migrations/003_toeic_theory.sql'), 'utf8');
db.transaction(() => {
  db.exec(sql);
  db.prepare("INSERT OR IGNORE INTO schema_migrations (version, applied_at) VALUES ('003_toeic_theory', ?)").run(Date.now());
})();
const result = db.prepare("SELECT COUNT(*) AS count FROM learning_materials WHERE module = 'toeic' AND topic_or_part IN ('grammar', 'vocabulary')").get();
console.log(JSON.stringify(result));
db.close();
