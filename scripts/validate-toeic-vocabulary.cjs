const TOPIC_COUNT = 15;

function validateEntry(entry) {
  const errors = [];
  if (!entry || typeof entry !== 'object') return ['entry is not an object'];
  for (const field of ['word', 'ipaUk', 'ipaUs', 'partOfSpeech', 'englishMeaning', 'vietnameseMeaning']) {
    if (typeof entry[field] !== 'string' || !entry[field].trim()) errors.push(`missing ${field}`);
  }
  if (!Number.isInteger(entry.topicIndex) || entry.topicIndex < 1 || entry.topicIndex > TOPIC_COUNT) errors.push('invalid topic');
  if (!Array.isArray(entry.examples) || entry.examples.length !== 2) errors.push('requires exactly 2 examples');
  for (const example of entry.examples ?? []) {
    if (!example || typeof example.englishText !== 'string' || !example.englishText.trim()) errors.push('missing English example');
    if (!example || typeof example.vietnameseText !== 'string' || !example.vietnameseText.trim()) errors.push('missing Vietnamese example');
  }
  return errors;
}

function validateEntries(entries) {
  const errors = [];
  const words = new Set();
  for (const [index, entry] of entries.entries()) {
    const key = String(entry.word ?? '').trim().toLowerCase();
    if (words.has(key)) errors.push({ index, errors: ['duplicate word'] });
    words.add(key);
    const entryErrors = validateEntry(entry);
    if (entryErrors.length) errors.push({ index, errors: entryErrors });
  }
  return errors;
}

module.exports = { validateEntry, validateEntries };

if (require.main === module) {
  const input = require(process.argv[2]);
  const errors = validateEntries(input);
  if (errors.length) { console.error(JSON.stringify(errors, null, 2)); process.exitCode = 1; }
  else console.log(`Validated ${input.length} vocabulary entries.`);
}
