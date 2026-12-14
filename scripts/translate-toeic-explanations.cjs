const Database = require('better-sqlite3');

const db = new Database(process.argv[2]);
const rows = db.prepare(`
  SELECT q.id, q.explanation
  FROM questions q
  JOIN datasets d ON d.id = q.dataset_id
  WHERE d.source = 'github.com/kdeppaei/toeic-question-ocean'
    AND d.status = 'active'
    AND q.explanation IS NOT NULL
    AND TRIM(q.explanation) <> ''
  ORDER BY q.id
`).all();

async function translate(text) {
  const url = new URL('https://translate.googleapis.com/translate_a/single');
  url.searchParams.set('client', 'gtx');
  url.searchParams.set('sl', 'auto');
  url.searchParams.set('tl', 'vi');
  url.searchParams.set('dt', 't');
  url.searchParams.set('q', text);
  const response = await fetch(url);
  if (!response.ok) throw new Error(`Translation HTTP ${response.status}`);
  const data = await response.json();
  return Array.isArray(data?.[0]) ? data[0].map((part) => part[0]).join('') : text;
}

(async () => {
  const update = db.prepare('UPDATE questions SET explanation = ? WHERE id = ?');
  let translated = 0;
  const batchSize = 12;
  for (let start = 0; start < rows.length; start += batchSize) {
    const batch = rows.slice(start, start + batchSize);
    const results = await Promise.all(batch.map((row) => translate(row.explanation)));
    const saveBatch = db.transaction(() => {
      batch.forEach((row, index) => update.run(results[index], row.id));
    });
    saveBatch();
    translated += batch.length;
    if (translated % 60 === 0 || translated === rows.length) console.log(`Translated ${translated}/${rows.length}`);
  }
  console.log(JSON.stringify({ total: rows.length, translated }, null, 2));
  db.close();
})().catch((error) => {
  console.error(error);
  db.close();
  process.exit(1);
});
