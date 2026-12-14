import Database from 'better-sqlite3';

export interface VocabularyTopicRow { slug: string; name: string; entryCount: number }
export interface VocabularyEntrySummaryRow {
  id: number; word: string; partOfSpeech: string; vietnameseMeaning: string; topicSlug: string; topicName: string;
}

export interface LegacyVocabularyMaterialRow { id: string; title: string; contentText: string }

export interface LegacyVocabularyEntry {
  id: number; word: string; partOfSpeech: string; vietnameseMeaning: string;
  topicSlug: 'legacy'; topicName: 'Bài học cũ'; sourceTitle: string;
}

export function mergeLegacyVocabulary(materials: LegacyVocabularyMaterialRow[], modernWords: Set<string>): LegacyVocabularyEntry[] {
  const result: LegacyVocabularyEntry[] = [];
  const seen = new Set([...modernWords].map((word) => word.trim().toLowerCase()));
  for (const material of materials) {
    for (const line of material.contentText.replace(/\\n/g, '\n').split(/\r?\n/)) {
      const separator = line.indexOf(':');
      if (separator < 0) continue;
      const rawWord = line.slice(0, separator).replace(/^[-•*]\s*/, '').replace(/\s*\([a-z]+\)\s*$/i, '').trim();
      const vietnameseMeaning = line.slice(separator + 1).trim();
      const key = rawWord.toLowerCase();
      if (!key || key.length < 2 || !vietnameseMeaning || seen.has(key)) continue;
      seen.add(key);
      result.push({
        id: -(result.length + 1), word: rawWord, partOfSpeech: '', vietnameseMeaning,
        topicSlug: 'legacy', topicName: 'Bài học cũ', sourceTitle: material.title,
      });
    }
  }
  return result;
}

function getLegacyVocabulary(db: Database.Database): LegacyVocabularyEntry[] {
  const materials = db.prepare(`
    SELECT m.id, m.title, m.content_text AS contentText
    FROM learning_materials m JOIN datasets d ON d.id=m.dataset_id
    WHERE m.module='toeic' AND m.topic_or_part='vocabulary' AND d.status='active'
    ORDER BY m.sort_order ASC, m.title ASC
  `).all() as LegacyVocabularyMaterialRow[];
  const modernWords = new Set((db.prepare('SELECT word FROM vocabulary_entries').all() as Array<{ word: string }>).map((row) => row.word));
  return mergeLegacyVocabulary(materials, modernWords);
}

export function listVocabularyTopics(db: Database.Database): VocabularyTopicRow[] {
  const topics = db.prepare(`
    SELECT t.slug, t.name, COUNT(e.id) AS entryCount
    FROM vocabulary_topics t
    LEFT JOIN vocabulary_entries e ON e.topic_id = t.id
    GROUP BY t.id ORDER BY t.sort_order ASC
  `).all() as VocabularyTopicRow[];
  const legacyCount = getLegacyVocabulary(db).length;
  return legacyCount > 0 ? [...topics, { slug: 'legacy', name: 'Bài học cũ', entryCount: legacyCount }] : topics;
}

export function listVocabularyEntries(db: Database.Database, filters: { topicSlug?: string; search?: string; page?: number; pageSize?: number } = {}) {
  const pageSize = Math.min(Math.max(filters.pageSize ?? 30, 1), 100);
  const page = Math.max(filters.page ?? 1, 1);
  const clauses: string[] = ['1=1'];
  const params: unknown[] = [];
  if (filters.topicSlug) { clauses.push('t.slug = ?'); params.push(filters.topicSlug); }
  if (filters.search?.trim()) { clauses.push('(e.word LIKE ? OR e.english_meaning LIKE ? OR e.vietnamese_meaning LIKE ?)'); const q = `%${filters.search.trim()}%`; params.push(q, q, q); }
  const where = clauses.join(' AND ');
  const modernItems = filters.topicSlug === 'legacy' ? [] : db.prepare(`
    SELECT e.id, e.word, e.part_of_speech AS partOfSpeech, e.vietnamese_meaning AS vietnameseMeaning,
           t.slug AS topicSlug, t.name AS topicName
    FROM vocabulary_entries e JOIN vocabulary_topics t ON t.id=e.topic_id
    WHERE ${where} ORDER BY e.word COLLATE NOCASE ASC
  `).all(...params) as VocabularyEntrySummaryRow[];
  const legacyItems = getLegacyVocabulary(db).filter((item) => {
    if (filters.topicSlug && filters.topicSlug !== 'legacy') return false;
    const query = filters.search?.trim().toLowerCase();
    return !query || `${item.word} ${item.vietnameseMeaning} ${item.sourceTitle}`.toLowerCase().includes(query);
  }).map(({ sourceTitle: _sourceTitle, ...item }) => item);
  const items = [...modernItems, ...legacyItems].sort((a, b) => a.word.localeCompare(b.word, 'en'));
  return { items: items.slice((page - 1) * pageSize, page * pageSize), total: items.length, page, pageSize };
}

export function getVocabularyEntry(db: Database.Database, id: number) {
  if (id < 0) {
    const legacy = getLegacyVocabulary(db).find((item) => item.id === id);
    if (!legacy) return null;
    return {
      id: legacy.id, word: legacy.word, partOfSpeech: legacy.partOfSpeech,
      vietnameseMeaning: legacy.vietnameseMeaning, ipaUk: '', ipaUs: '', englishMeaning: '',
      topicSlug: legacy.topicSlug, topicName: legacy.topicName,
      examples: [], source: { name: legacy.sourceTitle, url: '', license: 'Dữ liệu bài học cũ', attribution: 'StudyDesk' },
    };
  }
  const row = db.prepare(`
    SELECT e.id, e.word, e.part_of_speech AS partOfSpeech, e.vietnamese_meaning AS vietnameseMeaning,
           e.ipa_uk AS ipaUk, e.ipa_us AS ipaUs, e.english_meaning AS englishMeaning,
           t.slug AS topicSlug, t.name AS topicName, s.name AS sourceName, s.url AS sourceUrl,
           s.license AS sourceLicense, s.attribution AS sourceAttribution
    FROM vocabulary_entries e JOIN vocabulary_topics t ON t.id=e.topic_id
    JOIN vocabulary_sources s ON s.id=e.source_id WHERE e.id = ?
  `).get(id) as any;
  if (!row) return null;
  const examples = db.prepare(`SELECT example_order AS \"order\", english_text AS englishText, vietnamese_text AS vietnameseText FROM vocabulary_examples WHERE entry_id=? ORDER BY example_order`).all(id) as Array<{ order: 1|2; englishText: string; vietnameseText: string }>;
  if (examples.length !== 2) return null;
  return { ...row, examples, source: { name: row.sourceName, url: row.sourceUrl, license: row.sourceLicense, attribution: row.sourceAttribution } };
}
