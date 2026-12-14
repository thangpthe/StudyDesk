const Database = require('better-sqlite3');
const { syncToeicQuestionOcean } = require('../dist-electron/core/toeicSyncService.js');

const db = new Database(process.argv[2]);
syncToeicQuestionOcean(db)
  .then((result) => {
    const counts = db.prepare('SELECT topic_or_part AS part, COUNT(*) AS count FROM questions WHERE dataset_id = ? GROUP BY topic_or_part ORDER BY topic_or_part').all(result.dataset && result.dataset.id);
    console.log(JSON.stringify({ result, counts }, null, 2));
    db.close();
  })
  .catch((error) => {
    console.error(error);
    db.close();
    process.exit(1);
  });
