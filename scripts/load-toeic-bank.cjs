const Database = require('better-sqlite3');
const fs = require('node:fs');
const { syncToeicQuestionOcean, TOEIC_QUESTION_OCEAN_PART1_URL } = require('../dist-electron/core/toeicSyncService.js');

const db = new Database(process.argv[2]);
const source = fs.readFileSync(process.argv[3], 'utf8');
const part1Source = fs.readFileSync(process.argv[4], 'utf8');

(async () => {
  const result = await syncToeicQuestionOcean(db, async (url) => new Response(url === TOEIC_QUESTION_OCEAN_PART1_URL ? part1Source : source));
  if (result.dataset) {
    const imageRoot = require('node:path').join(require('node:path').dirname(process.argv[2]), '..', 'media', 'toeic');
    fs.mkdirSync(imageRoot, { recursive: true });
    const imageItems = [...part1Source.matchAll(/id:\s*"([^"]+)"[\s\S]*?image:\s*"([^"]+)"/g)];
    for (const [, id, relativeImage] of imageItems) {
      const fileName = require('node:path').basename(relativeImage);
      const response = await fetch(`https://raw.githubusercontent.com/kdeppaei/toeic-question-ocean/main/${relativeImage}`);
      if (response.ok) fs.writeFileSync(require('node:path').join(imageRoot, fileName), Buffer.from(await response.arrayBuffer()));
      db.prepare('UPDATE questions SET image_path = ? WHERE dataset_id = ? AND id = ?').run(`toeic/${fileName}`, result.dataset.id, `q-ocean-${result.dataset.version}-${id}`);
    }
  }
  const counts = db
    .prepare("SELECT topic_or_part AS part, COUNT(*) AS count FROM questions WHERE dataset_id = ? GROUP BY topic_or_part ORDER BY topic_or_part")
    .all(result.dataset && result.dataset.id);
  const imageCount = db.prepare('SELECT COUNT(*) AS count FROM questions WHERE dataset_id = ? AND image_path IS NOT NULL').get(result.dataset && result.dataset.id);
  console.log(JSON.stringify({ result, counts, imageCount }, null, 2));
  db.close();
})().catch((error) => {
  console.error(error);
  db.close();
  process.exit(1);
});
