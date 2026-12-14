import React, { useEffect, useState } from 'react';
import { VocabularyEntry, VocabularyEntrySummary, VocabularyTopic } from '@/shared/types/app';

export const ToeicVocabularyPage: React.FC = () => {
  const [topics, setTopics] = useState<VocabularyTopic[]>([]);
  const [items, setItems] = useState<VocabularyEntrySummary[]>([]);
  const [selected, setSelected] = useState<VocabularyEntry | null>(null);
  const [topicSlug, setTopicSlug] = useState('');
  const [search, setSearch] = useState('');
  const [page, setPage] = useState(1);
  const [total, setTotal] = useState(0);
  const [error, setError] = useState<string | null>(null);
  const pageSize = 30;
  const pageCount = Math.max(1, Math.ceil(total / pageSize));

  useEffect(() => { window.studyDesk?.vocabulary.listTopics().then(setTopics).catch((e) => setError(String(e))); }, []);
  useEffect(() => {
    setSelected(null);
    window.studyDesk?.vocabulary.listEntries({ topicSlug: topicSlug || undefined, search, page, pageSize })
      .then((result) => { setItems(result.items); setTotal(result.total); })
      .catch((e) => setError(String(e)));
  }, [topicSlug, search, page]);

  const openEntry = (id: number) => window.studyDesk?.vocabulary.getEntry(id).then(setSelected).catch((e) => setError(String(e)));

  if (selected) return <article className="vocabulary-detail card">
    <button className="vocabulary-back-btn" type="button" onClick={() => setSelected(null)}>← Danh sách từ vựng</button>
    <div className="vocabulary-detail-heading"><div><span className="vocabulary-detail-kicker">TOEIC VOCABULARY</span><h2>{selected.word}</h2></div>{selected.partOfSpeech && <span className="vocabulary-pos-badge">{selected.partOfSpeech}</span>}</div>
    {selected.ipaUk && <p className="vocabulary-ipa">UK {selected.ipaUk} · US {selected.ipaUs}</p>}
    <div className="vocabulary-meanings">{selected.englishMeaning && <div><small>English meaning</small><p>{selected.englishMeaning}</p></div>}<div><small>Nghĩa tiếng Việt</small><p>{selected.vietnameseMeaning}</p></div></div>
    {selected.examples.length > 0 && <section className="vocabulary-examples"><h3>Ví dụ</h3>{selected.examples.map((example) => <div className="vocabulary-example" key={example.order}><strong>{example.order}. {example.englishText}</strong><p>{example.vietnameseText}</p></div>)}</section>}
    {!selected.examples.length && <p className="vocabulary-legacy-note">Mục này được giữ lại từ bộ bài học vocab cũ và chưa có IPA hoặc ví dụ minh họa.</p>}
    <small className="vocabulary-source">Nguồn: {selected.source.url ? <a href={selected.source.url} target="_blank" rel="noreferrer">{selected.source.name}</a> : selected.source.name} · {selected.source.license}</small>
  </article>;

  return <section className="toeic-vocabulary-page">
    <header className="vocabulary-hero"><div><span className="vocabulary-eyebrow">TOEIC STUDY BANK</span><h2>Kho từ vựng TOEIC</h2><p>Tra cứu từ vựng theo chủ đề, xem nghĩa và ví dụ trong một giao diện gọn gàng.</p></div><div className="vocabulary-total"><strong>{total.toLocaleString('vi-VN')}</strong><span>từ trong danh sách</span></div></header>
    {error && <div className="alert-box danger">{error}</div>}
    <section className="vocabulary-controls" aria-label="Bộ lọc từ vựng"><label className="vocabulary-search"><span>Tìm kiếm</span><input value={search} onChange={(e) => { setSearch(e.target.value); setPage(1); }} placeholder="Từ, nghĩa tiếng Anh hoặc tiếng Việt..." /></label><label className="vocabulary-topic-filter"><span>Chủ đề</span><select value={topicSlug} onChange={(e) => { setTopicSlug(e.target.value); setPage(1); }}><option value="">Tất cả chủ đề</option>{topics.map((topic) => <option key={topic.slug} value={topic.slug}>{topic.name} ({topic.entryCount})</option>)}</select></label></section>
    <div className="vocabulary-list" aria-live="polite">{items.map((item) => <button type="button" className="vocabulary-row" key={item.id} onClick={() => openEntry(item.id)}><span className="vocabulary-row-main"><strong>{item.word}</strong><small>{item.partOfSpeech || 'Từ vựng'} · {item.topicName}</small></span><span className="vocabulary-row-meaning">{item.vietnameseMeaning}</span></button>)}{items.length === 0 && <div className="vocabulary-empty"><strong>Không tìm thấy từ phù hợp</strong><span>Hãy thử từ khóa khác hoặc chọn lại chủ đề.</span></div>}</div>
    <nav className="vocabulary-pagination" aria-label="Phân trang từ vựng"><button className="btn" disabled={page <= 1} onClick={() => setPage((p) => p - 1)}>← Trước</button><span>Trang <strong>{page}</strong> / {pageCount}</span><button className="btn" disabled={page >= pageCount} onClick={() => setPage((p) => p + 1)}>Sau →</button></nav>
  </section>;
};
