const Database = require('better-sqlite3');
const fs = require('node:fs');
const path = require('node:path');
const vm = require('node:vm');

const dbPath = process.argv[2];
const db = new Database(dbPath);
const mediaRoot = path.join(path.dirname(dbPath), '..', 'media', 'toeic');
const urls = [
  ...Array.from({ length: 20 }, (_, index) => `question-bank-v${index + 15}.js`),
  ...Array.from({ length: 8 }, (_, index) => `question-bank-v${index + 40}.js`),
  'question-bank-v50.js',
  'question-bank-v210.js',
];

async function main() {
  const dataset = db.prepare("SELECT id FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1").get();
  if (!dataset) throw new Error('Không tìm thấy bộ TOEIC đang kích hoạt.');
  const columns = db.prepare('PRAGMA table_info(questions)').all().map((column) => column.name);
  if (!columns.includes('listening_group_id')) db.exec('ALTER TABLE questions ADD COLUMN listening_group_id TEXT');
  if (!columns.includes('listening_transcript')) db.exec('ALTER TABLE questions ADD COLUMN listening_transcript TEXT');
  db.prepare("INSERT OR IGNORE INTO schema_migrations (version, applied_at) VALUES ('002_listening_groups', ?)").run(Date.now());
  const images = new Map();
  for (const file of urls) {
    const response = await fetch(`https://raw.githubusercontent.com/kdeppaei/toeic-question-ocean/main/${file}`);
    if (!response.ok) continue;
    const source = await response.text();
    if (!source.includes('window.BUILTIN_BANK')) continue;
    const sandbox = { window: { BUILTIN_BANK: [] } };
    vm.runInNewContext(source, sandbox, { timeout: 1000 });
    for (const item of sandbox.window.BUILTIN_BANK) {
      if (item.id && item.image) images.set(item.id, item.image);
    }
  }

  fs.mkdirSync(mediaRoot, { recursive: true });
  const update = db.prepare('UPDATE questions SET image_path = ?, listening_group_id = ?, listening_transcript = ? WHERE dataset_id = ? AND id LIKE ?');
  let restored = 0;
  for (const [id, relativeImage] of images) {
    const response = await fetch(`https://raw.githubusercontent.com/kdeppaei/toeic-question-ocean/main/${relativeImage}`);
    if (!response.ok) continue;
    const fileName = path.basename(relativeImage);
    fs.writeFileSync(path.join(mediaRoot, fileName), Buffer.from(await response.arrayBuffer()));
    update.run(`toeic/${fileName}`, null, null, dataset.id, `%-${id}`);
    restored++;
  }
  const updateListening = db.prepare('UPDATE questions SET listening_group_id = ?, listening_transcript = ? WHERE dataset_id = ? AND id LIKE ?');
  for (const file of urls) {
    const response = await fetch(`https://raw.githubusercontent.com/kdeppaei/toeic-question-ocean/main/${file}`);
    if (!response.ok) continue;
    const source = await response.text();
    if (!source.includes('window.BUILTIN_BANK')) continue;
    const sandbox = { window: { BUILTIN_BANK: [] } };
    vm.runInNewContext(source, sandbox, { timeout: 1000 });
    for (const item of sandbox.window.BUILTIN_BANK) {
      if (item.id && (item.part === '3' || item.part === '4')) updateListening.run(item.groupId || null, item.audioText || null, dataset.id, `%-${item.id}`);
    }
  }
  const linked = db.prepare('SELECT COUNT(*) AS count FROM questions WHERE dataset_id = ? AND topic_or_part = \'part1\' AND image_path IS NOT NULL').get(dataset.id);
  console.log(JSON.stringify({ datasetId: dataset.id, restored, linked }, null, 2));
  db.close();
}

main().catch((error) => { console.error(error); db.close(); process.exit(1); });
