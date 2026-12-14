const fs = require('node:fs');
const path = require('node:path');

const sourcePath = process.argv[2] || path.resolve(__dirname, '../.tmp-grammar/grammar.csv');
const outputPath = process.argv[3] || path.resolve(__dirname, '../electron/infrastructure/db/migrations/006_toeic_grammar_open_topics.sql');

function parseCsv(text) {
  const rows = [];
  let row = [];
  let field = '';
  let quoted = false;
  for (let index = 0; index < text.length; index += 1) {
    const char = text[index];
    const next = text[index + 1];
    if (char === '"' && quoted && next === '"') { field += '"'; index += 1; continue; }
    if (char === '"') { quoted = !quoted; continue; }
    if (char === ',' && !quoted) { row.push(field); field = ''; continue; }
    if ((char === '\n' || char === '\r') && !quoted) {
      if (char === '\r' && next === '\n') index += 1;
      row.push(field); field = '';
      if (row.some(Boolean)) rows.push(row);
      row = [];
      continue;
    }
    field += char;
  }
  if (field || row.length) { row.push(field); rows.push(row); }
  return rows;
}

const topicLabels = {
  'The verb be and there is': 'Động từ be và there is',
  'Verb tenses': 'Các thì trong tiếng Anh',
  'Modal verbs and the subjunctive': 'Động từ khuyết thiếu và giả định',
  'Sentences, questions and connectors': 'Câu, câu hỏi và liên từ',
  'Articles': 'Mạo từ a, an, the',
  'Prepositions': 'Giới từ',
  'Nouns, pronouns and determiners': 'Danh từ, đại từ và từ hạn định',
  'Adjectives and adverbs': 'Tính từ và trạng từ',
  'Conditionals': 'Câu điều kiện',
  'Relative clauses': 'Mệnh đề quan hệ',
  'Verb patterns and phrasal verbs': 'Mẫu động từ và cụm động từ',
  'Passive voice': 'Câu bị động',
  'Reported speech': 'Câu tường thuật',
  'Gerunds and infinitives': 'Danh động từ và động từ nguyên mẫu',
  'Comparatives and superlatives': 'So sánh hơn và so sánh nhất',
};

function sql(value) { return `'${String(value).replace(/'/g, "''")}'`; }

const [header, ...dataRows] = parseCsv(fs.readFileSync(sourcePath, 'utf8'));
const columns = Object.fromEntries(header.map((name, index) => [name, index]));
const groups = new Map();
for (const row of dataRows) {
  const topic = row[columns.topic]?.trim();
  if (!topic || !row[columns.wrong] || !row[columns.right]) continue;
  if (!groups.has(topic)) groups.set(topic, []);
  groups.get(topic).push(
    `Sai: ${row[columns.wrong].trim()}\nĐúng: ${row[columns.right].trim()}\nGiải thích: ${(row[columns.why] || '').trim()}\nCấp độ: ${row[columns.level].trim()}`
  );
}

const lines = [
  '-- Source: EnglishCue Grammar Mistakes by CEFR Level',
  '-- License: Creative Commons Attribution 4.0 International',
  '-- Attribution: https://englishcue.app/datasets/english-grammar-mistakes-by-cefr-level',
  'DELETE FROM learning_materials WHERE id LIKE \'mat-toeic-grammar-open-%\';',
];
let order = 40;
for (const [topic, entries] of groups) {
  const id = `mat-toeic-grammar-open-${String(order - 39).padStart(2, '0')}`;
  const title = `Grammar — ${topicLabels[topic] || topic}`;
  const content = `${entries.join('\\n\\n')}\\n\\nNguồn mở: EnglishCue Grammar Dataset (CC BY 4.0).`;
  lines.push(`INSERT INTO learning_materials (id, dataset_id, module, topic_or_part, title, content_text, sort_order)
SELECT ${sql(id)}, id, 'toeic', 'grammar', ${sql(title)}, ${sql(content)}, ${order}
FROM datasets WHERE module = 'toeic' AND status = 'active' ORDER BY import_date DESC LIMIT 1;`);
  order += 1;
}

fs.writeFileSync(outputPath, `${lines.join('\n\n')}\n`, 'utf8');
console.log(JSON.stringify({ topics: groups.size, rows: dataRows.length, outputPath }, null, 2));
