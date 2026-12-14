const fs = require('node:fs');
const path = require('node:path');

const workspace = path.resolve(__dirname, '..');
const sourceDir = process.argv[2] || path.join(workspace, '.tmp-vocab');
const outputPath = process.argv[3] || path.join(workspace, 'electron/infrastructure/db/migrations/005_toeic_vocabulary_2000.sql');
const batchSize = 12;

function readWords(fileName) {
  return fs.readFileSync(path.join(sourceDir, fileName), 'utf8')
    .split(/\r?\n/)
    .slice(1)
    .map((line) => line.split(',')[0].trim().toLowerCase())
    .filter((word) => word && /^[a-z][a-z -]+$/i.test(word));
}

async function translate(text) {
  const url = new URL('https://translate.googleapis.com/translate_a/single');
  url.searchParams.set('client', 'gtx');
  url.searchParams.set('sl', 'en');
  url.searchParams.set('tl', 'vi');
  url.searchParams.set('dt', 't');
  url.searchParams.set('q', text);
  const response = await fetch(url);
  if (!response.ok) throw new Error(`Translation HTTP ${response.status}`);
  const data = await response.json();
  return Array.isArray(data?.[0]) ? data[0].map((part) => part[0]).join('') : text;
}

function sql(value) {
  return `'${String(value).replace(/'/g, "''")}'`;
}

(async () => {
  const uniqueWords = [...new Set([...readWords('tsl.csv'), ...readWords('bsl.csv')])].slice(0, 2000);
  if (uniqueWords.length < 2000) throw new Error(`Only ${uniqueWords.length} unique words found`);

  const meanings = new Array(uniqueWords.length);
  for (let start = 0; start < uniqueWords.length; start += batchSize) {
    const batch = uniqueWords.slice(start, start + batchSize);
    const translated = await Promise.all(batch.map((word) => translate(word)));
    translated.forEach((meaning, index) => { meanings[start + index] = meaning; });
    const completed = Math.min(start + batch.length, uniqueWords.length);
    if (completed % 120 === 0 || completed === uniqueWords.length) console.log(`Translated ${completed}/${uniqueWords.length}`);
  }

  const groups = [];
  for (let start = 0; start < uniqueWords.length; start += 200) {
    const entries = uniqueWords.slice(start, start + 200).map((word, index) => `${word}: ${meanings[start + index]}`);
    groups.push({
      id: `mat-toeic-vocab-open-${String(groups.length + 1).padStart(2, '0')}`,
      title: `TOEIC & Business Vocabulary — Nhóm ${groups.length + 1}`,
      content: entries.join('\\n'),
      sortOrder: 100 + groups.length,
    });
  }

  const lines = [
    '-- Sources: TOEIC Service List 1.2 and Business Service List 1.2',
    '-- License: Creative Commons Attribution-ShareAlike 4.0 International',
    '-- Source: https://www.newgeneralservicelist.com/toeic-service-list',
    '-- Source: https://www.newgeneralservicelist.com/business-service-list',
    'DELETE FROM learning_materials WHERE id LIKE \'mat-toeic-vocab-open-%\';',
    ...groups.map((group) => `INSERT INTO learning_materials (id, dataset_id, module, topic_or_part, title, content_text, sort_order)
SELECT ${sql(group.id)}, id, 'toeic', 'vocabulary', ${sql(group.title)}, ${sql(group.content)}, ${group.sortOrder}
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;`),
  ];
  fs.writeFileSync(outputPath, `${lines.join('\n\n')}\n`, 'utf8');
  console.log(JSON.stringify({ words: uniqueWords.length, groups: groups.length, outputPath }, null, 2));
})();
