const fs = require('node:fs');
const path = require('node:path');
const Database = require('better-sqlite3');

const workspace = path.resolve(__dirname, '..');
const dictionaryPath = process.argv[2] || path.join(process.env.TEMP, 'studydesk-skypedia-complete.db');
const outputPath = process.argv[3] || path.join(workspace, 'electron/infrastructure/db/migrations/017_toeic_vocabulary_5000.sql');
const sourceDir = path.join(workspace, '.tmp-vocab');
const ecdictPath = process.argv[4] || path.join(process.env.TEMP, 'studydesk-ecdict.csv');
const topicSlugs = [
  'office-workplace', 'meetings', 'recruitment-hr', 'finance-accounting', 'sales-marketing',
  'shipping-logistics', 'travel-tourism', 'hotel-accommodation', 'restaurant-food',
  'customer-service', 'technology', 'manufacturing', 'contracts-legal',
  'property-construction', 'training-education',
];

function readList(file) {
  const text = fs.readFileSync(file, 'utf8');
  return text.split(/\r?\n/).map((line) => line.trim().toLowerCase())
    .filter((word) => /^[a-z]+(?:[ -][a-z]+)*$/.test(word));
}

function readCsv(file) {
  return fs.readFileSync(file, 'utf8').split(/\r?\n/).slice(1)
    .map((line) => line.split(',')[0].trim().toLowerCase())
    .filter((word) => /^[a-z]+(?:[ -][a-z]+)*$/.test(word));
}

function sql(value) {
  return `'${String(value).replace(/'/g, "''")}'`;
}

function parseCsv(text) {
  const rows = [];
  let row = [], field = '', quoted = false;
  for (let index = 0; index < text.length; index += 1) {
    const char = text[index];
    if (quoted) {
      if (char === '"' && text[index + 1] === '"') { field += '"'; index += 1; }
      else if (char === '"') quoted = false;
      else field += char;
    } else if (char === '"') quoted = true;
    else if (char === ',') { row.push(field); field = ''; }
    else if (char === '\n') { row.push(field.replace(/\r$/, '')); rows.push(row); row = []; field = ''; }
    else field += char;
  }
  if (field || row.length) { row.push(field); rows.push(row); }
  return rows;
}

function topicFor(word, pos) {
  const groups = [
    ['shipping-logistics', /ship|cargo|freight|deliver|warehouse|custom|export|import|transport|package|parcel|route|truck|port|mail/],
    ['hotel-accommodation', /hotel|room|lodg|guest|reservation|accommod|suite|lobby|housekeep|checkin|checkout/],
    ['restaurant-food', /food|meal|restaurant|menu|dish|cook|kitchen|cater|beverage|drink|taste|serve|waiter|dine/],
    ['travel-tourism', /travel|trip|tour|flight|airport|ticket|passport|luggage|vacation|visit|tourist|destination|train/],
    ['technology', /data|computer|software|internet|network|digital|system|online|website|device|program|technology|file|security|web/],
    ['manufacturing', /factory|manufactur|product|machine|equipment|produce|quality|material|assembly|industry|repair|operate/],
    ['contracts-legal', /contract|legal|law|agreement|policy|regulation|permit|license|claim|court|obligation|clause|rights/],
    ['property-construction', /build|construct|property|house|office|real estate|rent|lease|floor|space|design|architect|repair|facility/],
    ['recruitment-hr', /job|work|employ|staff|career|hire|recruit|salary|benefit|training|interview|applicant|manager|personnel/],
    ['finance-accounting', /bank|account|finance|money|cost|price|pay|tax|budget|invest|profit|income|expense|loan|credit|fund/],
    ['sales-marketing', /advertis|market|sell|sale|customer|brand|client|product|promotion|purchase|order|commercial/],
    ['meetings', /meeting|conference|discuss|agenda|schedule|appoint|presentation|seminar|committee|attend/],
    ['training-education', /school|learn|teach|course|class|student|education|exam|study|lesson|skill|knowledge/],
    ['customer-service', /service|complaint|help|support|question|request|satisf|feedback|answer|assist/],
  ];
  const match = groups.find(([, pattern]) => pattern.test(word));
  if (match) return match[0];
  if (/^(n|v|adj|adv|prep|conj)/i.test(pos || '')) return 'office-workplace';
  return 'office-workplace';
}

function pickPronunciation(rows, preferred) {
  return rows.find((row) => row.region === preferred)?.ipa
    || rows.find((row) => ['BrE', 'UK', 'uk', 'Received-Pronunciation'].includes(row.region))?.ipa
    || rows[0]?.ipa || '';
}

const dictionary = new Database(dictionaryPath, { readonly: true });
const ecdictRows = parseCsv(fs.readFileSync(ecdictPath, 'utf8'));
const ecdict = new Map();
for (const row of ecdictRows.slice(1)) {
  const word = (row[0] || '').trim().toLowerCase();
  const definition = (row[2] || '').replace(/\s+/g, ' ').trim();
  if (word && definition && !ecdict.has(word)) ecdict.set(word, { definition, pos: (row[4] || '').trim(), tag: (row[7] || '').trim() });
}
const getWord = dictionary.prepare('SELECT id, word FROM words WHERE lang_code = ? AND lower(word) = ? LIMIT 1');
const getPronunciations = dictionary.prepare('SELECT ipa, region FROM pronunciations WHERE word_id = ? ORDER BY id');
const getDefinitions = dictionary.prepare(`
  SELECT d.pos, d.definition, wd.example
  FROM word_definitions wd JOIN definitions d ON d.id = wd.definition_id
  WHERE wd.word_id = ? ORDER BY wd.id
`);

const sources = [
  ...readCsv(path.join(sourceDir, 'tsl.csv')),
  ...readCsv(path.join(sourceDir, 'bsl.csv')),
  ...readList(path.join(process.env.TEMP, 'studydesk-oxford-3000.txt')),
  ...readList(path.join(process.env.TEMP, 'studydesk-oxford-5000.txt')),
  ...fs.readFileSync(path.join(process.env.TEMP, 'studydesk-ngsl.csv'), 'utf8').split(/\r?\n/).slice(1)
    .map((line) => line.split(',')[0].trim().toLowerCase())
    .filter((word) => /^[a-z]+(?:[ -][a-z]+)*$/.test(word)),
  ...[...ecdict.entries()]
    .filter(([, entry]) => /business|cet[468]|toefl|ielts|gk|gre/i.test(entry.tag || ''))
    .map(([word]) => word),
];
const orderedWords = [...new Set(sources)];
const selected = [];
const skipped = { missingDictionary: 0, missingIpa: 0, missingMeaning: 0, missingExamples: 0 };

for (const word of orderedWords) {
  if (selected.length >= 5000) break;
  const record = getWord.get('en', word);
  if (!record) { skipped.missingDictionary += 1; continue; }
  const definitions = getDefinitions.all(record.id)
    .filter((item) => item.definition && item.example && item.example.trim())
    .filter((item) => !/^abbreviation|^variant/i.test(item.pos || ''));
  const pronunciations = getPronunciations.all(record.id).filter((item) => item.ipa && item.ipa.trim());
  if (pronunciations.length === 0) { skipped.missingIpa += 1; continue; }
  if (definitions.length === 0) { skipped.missingMeaning += 1; continue; }
  const first = definitions[0];
  const english = ecdict.get(word);
  if (!english) { skipped.missingMeaning += 1; continue; }
  const examples = [...new Map(definitions.map((item) => [item.example.trim(), item.example.trim()])).values()].slice(0, 2);
  if (examples.length < 2) { skipped.missingExamples += 1; continue; }
  selected.push({
    word,
    ipaUk: pickPronunciation(pronunciations, 'BrE'),
    ipaUs: pickPronunciation(pronunciations, 'General-American'),
    pos: english.pos || first.pos || 'unknown',
    englishMeaning: english.definition,
    vietnameseMeaning: definitions.map((item) => item.definition).slice(0, 3).join('; '),
    examples,
    topic: topicFor(word, first.pos),
  });
}

if (selected.length < 5000) {
  throw new Error(`Only ${selected.length} complete entries found; refusing to generate a fake 5000-word seed. Skipped: ${JSON.stringify(skipped)}`);
}

const lines = [
  '-- Generated from TSL 1.2, BSL 1.2, Oxford 3000/5000 word lists and Skypedia dictionary data.',
  '-- Skypedia license: CC BY-SA 4.0. Oxford list license/redistribution terms must be reviewed before publishing externally.',
  "INSERT OR IGNORE INTO vocabulary_sources (id, name, url, license, attribution, version, imported_at) VALUES ('toeic-vocabulary-5000', 'TOEIC 5000 curated vocabulary', 'https://github.com/skypediacode/english-vietnamese-dictionary', 'CC BY-SA 4.0 plus source-list terms', 'TSL, BSL, Oxford 3000/5000, Skypedia contributors', '2026-12', strftime('%s','now') * 1000);",
];
selected.forEach((entry, index) => {
  const entryKey = `toeic-vocab-${String(index + 1).padStart(4, '0')}`;
  lines.push(`INSERT OR IGNORE INTO vocabulary_entries (source_id, word, ipa_uk, ipa_us, part_of_speech, english_meaning, vietnamese_meaning, topic_id, sort_order) SELECT 'toeic-vocabulary-5000', ${sql(entry.word)}, ${sql(entry.ipaUk)}, ${sql(entry.ipaUs)}, ${sql(entry.pos)}, ${sql(entry.englishMeaning)}, ${sql(entry.vietnameseMeaning)}, id, ${index + 1} FROM vocabulary_topics WHERE slug = ${sql(entry.topic)};`);
  entry.examples.forEach((example, exampleIndex) => {
    lines.push(`INSERT OR IGNORE INTO vocabulary_examples (entry_id, example_order, english_text, vietnamese_text) SELECT id, ${exampleIndex + 1}, ${sql(example)}, ${sql(example)} FROM vocabulary_entries WHERE word = ${sql(entry.word)};`);
  });
});
fs.writeFileSync(outputPath, `${lines.join('\n')}\n`, 'utf8');
console.log(JSON.stringify({ selected: selected.length, skipped, outputPath }, null, 2));
