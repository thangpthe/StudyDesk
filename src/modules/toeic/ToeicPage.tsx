import React, { useEffect, useState } from 'react';
import {
  ExamHistoryItem,
  ExamSessionView,
  LearningMaterial,
  QuestionItem,
  ToeicTestSetSummary,
} from '@/shared/types/app';
import { PracticeRunner } from '@/core/components/PracticeRunner';
import { GrammarDetailView } from './GrammarDetailView';
import { VocabularyDetailView } from './VocabularyDetailView';
import { ToeicMiniGames } from './ToeicMiniGames';
import { ToeicVocabularyPage } from './ToeicVocabularyPage';

type ToeicTab = 'learning' | 'vocabulary' | 'practice' | 'games' | 'bank' | 'history';

const SHOW_TOEIC_PRACTICE_TAB = false;

const formatDurationMs = (ms: number): string => {
  const totalSeconds = Math.max(0, Math.round(ms / 1000));
  const hours = Math.floor(totalSeconds / 3600);
  const minutes = Math.floor((totalSeconds % 3600) / 60);
  const seconds = totalSeconds % 60;
  if (hours > 0) {
    return minutes > 0 ? `${hours} giờ ${minutes} phút` : `${hours} giờ`;
  }
  if (minutes > 0) {
    return seconds > 0 ? `${minutes} phút ${seconds} giây` : `${minutes} phút`;
  }
  return `${seconds} giây`;
};

const TOEIC_PARTS: Array<{ id: string; label: string }> = [
  { id: 'part1', label: 'Part 1 (Mô tả tranh)' },
  { id: 'part2', label: 'Part 2 (Hỏi - Đáp)' },
  { id: 'part3', label: 'Part 3 (Hội thoại)' },
  { id: 'part4', label: 'Part 4 (Bài nói)' },
  { id: 'part5', label: 'Part 5 (Điền câu)' },
  { id: 'part6', label: 'Part 6 (Điền đoạn văn)' },
  { id: 'part7', label: 'Part 7 (Đọc hiểu)' },
];

const THEORY_TOPICS: Record<string, { label: string; description: string; icon: string; tone: string }> = {
  grammar: { label: 'Grammar', description: 'Nắm quy tắc để xử lý nhanh Part 5–6.', icon: 'Aa', tone: 'blue' },
  vocabulary: { label: 'Vocabulary', description: 'Từ vựng và cụm từ thường gặp trong môi trường công sở.', icon: '語', tone: 'purple' },
};

export interface GrammarSection {
  label: string;
  text: string;
}

export interface VocabularyEntry {
  word: string;
  meaning: string;
}

export interface GrammarPracticeItem {
  id: string;
  prompt: string;
  options: Array<{ key: string; text: string }>;
  correctKey: string;
  explanation: string;
}

const GRAMMAR_HEADINGS: Array<[RegExp, string]> = [
  [/^quy\s*tac$/i, 'Quy tắc'],
  [/^cau\s*truc$/i, 'Cấu trúc'],
  [/^vi\s*du$/i, 'Ví dụ'],
  [/^meo$/i, 'Mẹo'],
  [/^luu\s*y$/i, 'Lưu ý'],
];

const normalizeGrammarHeading = (value: string) => value
  .normalize('NFD')
  .replace(/[\u0300-\u036f]/g, '')
  .trim()
  .toLowerCase();

export const formatGrammarSections = (content: string): GrammarSection[] => {
  const paragraphs = content
    .replace(/\r\n?/g, '\n')
    .split(/\n\s*\n/)
    .map((paragraph) => paragraph.trim())
    .filter(Boolean);

  return paragraphs.map((paragraph, index) => {
    const lines = paragraph.split('\n').map((line) => line.trim()).filter(Boolean);
    const firstLine = lines[0] ?? '';
    const headingMatch = firstLine.match(/^(.+?)\s*[:：]\s*(.*)$/);
    const heading = headingMatch
      ? GRAMMAR_HEADINGS.find(([pattern]) => pattern.test(normalizeGrammarHeading(headingMatch[1])))?.[1]
      : undefined;

    if (heading) {
      const inlineText = headingMatch?.[2] ?? '';
      return { label: heading, text: [inlineText, ...lines.slice(1)].filter(Boolean).join('\n') };
    }

    if (/^mẹo\s*[:：]/i.test(firstLine)) {
      return { label: 'Mẹo', text: firstLine.replace(/^mẹo\s*[:：]\s*/i, '').trim() };
    }

    if (lines.length > 0 && lines.every((line) => /^[-•*]\s*/.test(line))) {
      return { label: 'Điểm cần nhớ', text: lines.join('\n') };
    }

    return { label: index === 0 ? 'Quy tắc' : 'Giải thích', text: lines.join('\n') };
  });
};

export const getAdjacentMaterialIds = (materialIds: string[], currentId: string) => {
  const currentIndex = materialIds.indexOf(currentId);
  return {
    previousId: currentIndex > 0 ? materialIds[currentIndex - 1] : null,
    nextId: currentIndex >= 0 && currentIndex < materialIds.length - 1 ? materialIds[currentIndex + 1] : null,
  };
};

export const formatVocabularyEntries = (content: string): VocabularyEntry[] => content
  .replace(/\\n/g, '\n')
  .replace(/\r\n?/g, '\n')
  .split('\n')
  .map((line) => line.trim())
  .filter(Boolean)
  .map((line) => {
    const separatorIndex = line.indexOf(':');
    if (separatorIndex < 0) return { word: line, meaning: '' };
    return {
      word: line.slice(0, separatorIndex).trim(),
      meaning: line.slice(separatorIndex + 1).trim(),
    };
  });

const parseGrammarQuestionBlocks = (normalized: string): GrammarPracticeItem[] => {
  const items: GrammarPracticeItem[] = [];
  for (const chunk of normalized.split(/\n\s*\n/)) {
    const lines = chunk.split('\n').map((line) => line.trim()).filter(Boolean);
    if (!lines[0]?.startsWith('Câu hỏi:')) continue;
    const prompt = lines[0].replace(/^Câu hỏi:\s*/, '').trim();
    const options = lines
      .map((line) => line.match(/^([A-D])\.\s*(.+)$/))
      .filter((match): match is RegExpMatchArray => match !== null)
      .map((match) => ({ key: match[1], text: match[2].trim() }));
    const correctKey = chunk.match(/Đáp án:\s*([A-D])/)?.[1] ?? '';
    const explanation = chunk.match(/Giải thích:\s*(.*)/)?.[1]?.trim() ?? 'Xem lại quy tắc của bài học.';
    if (!prompt || options.length < 2 || !options.some((option) => option.key === correctKey)) continue;
    items.push({ id: `grammar-practice-${items.length + 1}`, prompt, options, correctKey, explanation });
  }
  return items;
};

export const formatGrammarPractice = (content: string): GrammarPracticeItem[] => {
  const normalized = content.replace(/\\n/g, '\n').replace(/\r\n?/g, '\n');
  const questionBlocks = parseGrammarQuestionBlocks(normalized);
  if (questionBlocks.length > 0) return questionBlocks.slice(0, 20);
  const chunks = normalized.split(/\n\s*\n/).filter((chunk) => chunk.includes('Sai:') && chunk.includes('Đúng:'));
  return chunks.map((chunk, index) => {
    const wrong = chunk.match(/Sai:\s*(.*)/)?.[1]?.trim() ?? '';
    const right = chunk.match(/Đúng:\s*(.*)/)?.[1]?.trim() ?? '';
    const explanation = chunk.match(/Giải thích:\s*(.*)/)?.[1]?.trim() ?? 'So sánh cấu trúc câu.';
    return {
      id: `grammar-practice-${index + 1}`,
      prompt: 'Chọn câu đúng:',
      options: [{ key: 'A', text: wrong }, { key: 'B', text: right }],
      correctKey: 'B',
      explanation,
    };
  }).slice(0, 20);
};

interface ToeicPageProps {
  onStartExam: (session: ExamSessionView) => void;
  onReviewExam: (session: ExamSessionView) => void;
}

export const ToeicPage: React.FC<ToeicPageProps> = ({
  onStartExam,
  onReviewExam,
}) => {
  const [tab, setTab] = useState<ToeicTab>('learning');
  const [learningTopic, setLearningTopic] = useState<string>('');
  const [learningCategory, setLearningCategory] = useState<'all' | 'grammar' | 'vocabulary'>('all');
  const [learningSearch, setLearningSearch] = useState('');
  const [selectedMaterialId, setSelectedMaterialId] = useState<string | null>(null);
  const [practicePart, setPracticePart] = useState<string>('');
  const [materials, setMaterials] = useState<LearningMaterial[]>([]);
  const [allTheoryMaterials, setAllTheoryMaterials] = useState<LearningMaterial[]>([]);
  const [questions, setQuestions] = useState<QuestionItem[]>([]);
  const [grammarPracticeQuestions, setGrammarPracticeQuestions] = useState<QuestionItem[]>([]);
  const [grammarAnswers, setGrammarAnswers] = useState<Record<string, string>>({});
  const [bookmarkedOnly, setBookmarkedOnly] = useState(false);
  const [incorrectOnly, setIncorrectOnly] = useState(false);
  const [history, setHistory] = useState<ExamHistoryItem[]>([]);
  const [toeicSets, setToeicSets] = useState<ToeicTestSetSummary[]>([]);
  const [bankFilter, setBankFilter] = useState<'all' | 'todo' | 'done'>('all');
  const [examError, setExamError] = useState<string | null>(null);

  useEffect(() => {
    if (!window.studyDesk) return;
    window.studyDesk.learning
      .getMaterials('toeic', learningTopic || undefined)
      .then(setMaterials)
      .catch(console.error);
  }, [learningTopic]);

  useEffect(() => {
    if (!window.studyDesk) return;
    window.studyDesk.learning
      .getQuestions('toeic', {
        topicOrPart: practicePart || undefined,
        bookmarkedOnly,
        incorrectOnly,
      })
      .then(setQuestions)
      .catch(console.error);
  }, [practicePart, bookmarkedOnly, incorrectOnly]);

  useEffect(() => {
    if (!window.studyDesk) return;
    window.studyDesk.learning
      .getQuestions('toeic', { topicOrPart: 'part5' })
      .then(setGrammarPracticeQuestions)
      .catch(console.error);
    window.studyDesk.learning
      .getMaterials('toeic')
      .then(setAllTheoryMaterials)
      .catch(console.error);
  }, []);

  useEffect(() => {
    if (tab === 'history' && window.studyDesk) {
      window.studyDesk.exam.getHistory('toeic').then(setHistory).catch(console.error);
    }
    if (tab === 'bank' && window.studyDesk) {
      window.studyDesk.exam.listToeicSets().then(setToeicSets).catch(console.error);
    }
  }, [tab]);

  const handleToggleBookmark = (questionId: string, next: boolean) => {
    setQuestions((prev) =>
      prev.map((q) => (q.id === questionId ? { ...q, isBookmarked: next } : q))
    );
  };

  const handleOpenHistoryDetail = async (sessionId: string) => {
    if (!window.studyDesk) return;
    const detail = await window.studyDesk.exam.getDetail(sessionId);
    if (detail) onReviewExam(detail);
  };

  const visibleMaterials = materials.filter((material) => {
    const matchesCategory = learningCategory === 'all' || material.topicOrPart === learningCategory;
    const query = learningSearch.trim().toLowerCase();
    const matchesSearch = !query || `${material.title} ${material.contentText}`.toLowerCase().includes(query);
    return matchesCategory && matchesSearch;
  });

  const selectedMaterial = visibleMaterials.find((material) => material.id === selectedMaterialId) ?? null;
  const adjacentMaterialIds = selectedMaterial
    ? getAdjacentMaterialIds(visibleMaterials.map((material) => material.id), selectedMaterial.id)
    : { previousId: null, nextId: null };
  const grammarSourcePractice = selectedMaterial?.topicOrPart === 'grammar'
    ? formatGrammarPractice(selectedMaterial.contentText)
    : [];
  const grammarPractice = grammarSourcePractice.length > 0
    ? grammarSourcePractice
    : grammarPracticeQuestions.slice(0, 20).map((question) => ({
      id: question.id,
      prompt: question.questionText,
      options: question.options,
      correctKey: question.correctKey,
      explanation: question.explanation,
    }));

  return (
    <div>
      <div className="page-header">
        <h2>TOEIC Listening &amp; Reading</h2>
        <p>Mục tiêu 600–750 — Ngữ pháp, Từ vựng và Luyện tập Reading (Part 5 6 7)</p>
      </div>

      <div className="tabs">
        <button type="button" className={`tab-btn ${tab === 'vocabulary' ? 'active' : ''}`} onClick={() => setTab('vocabulary')}>Vocabulary</button>
        <button
          type="button"
          className={`tab-btn ${tab === 'learning' ? 'active' : ''}`}
          onClick={() => setTab('learning')}
        >
          Học tập
        </button>
        {SHOW_TOEIC_PRACTICE_TAB && (
          <button
            type="button"
            className={`tab-btn ${tab === 'practice' ? 'active' : ''}`}
            onClick={() => setTab('practice')}
          >
            Luyện tập
          </button>
        )}
        <button
          type="button"
          className={`tab-btn ${tab === 'games' ? 'active' : ''}`}
          onClick={() => setTab('games')}
        >
          Mini Game
        </button>
        <button
          type="button"
          className={`tab-btn ${tab === 'bank' ? 'active' : ''}`}
          onClick={() => setTab('bank')}
        >
          Luyện tập Reading (Part 5 6 7)
        </button>
        <button
          type="button"
          className={`tab-btn ${tab === 'history' ? 'active' : ''}`}
          onClick={() => setTab('history')}
        >
          Phân tích &amp; Lịch sử
        </button>
      </div>

      {tab === 'vocabulary' && <ToeicVocabularyPage />}

      {tab === 'learning' && (
        <div className="theory-page">
          <div className="theory-hero">
            <div>
              <span className="theory-eyebrow">TOEIC KNOWLEDGE HUB</span>
              <h3>Học đúng chủ đề, tiến bộ rõ ràng</h3>
              <p>Hệ thống hóa Grammar và Vocabulary theo những gì thường xuất hiện trong đề TOEIC.</p>
            </div>
            <div className="theory-hero-stat"><strong>{materials.length}</strong><span>bài học</span></div>
          </div>

          <div className="theory-category-grid">
            {(['grammar', 'vocabulary'] as const).map((category) => {
              const topic = THEORY_TOPICS[category];
              const count = materials.filter((material) => material.topicOrPart === category).length;
              return (
                <button
                  type="button"
                  key={category}
                  className={`theory-category-card ${learningCategory === category ? 'selected' : ''}`}
                  onClick={() => { setLearningCategory(category); setLearningTopic(category); }}
                >
                  <span className={`theory-icon ${topic.tone}`}>{topic.icon}</span>
                  <span className="theory-category-copy"><strong>{topic.label}</strong><small>{topic.description}</small></span>
                  <span className="theory-count">{count} bài →</span>
                </button>
              );
            })}
          </div>

          <div className="theory-toolbar">
            <div className="theory-filter-tabs">
              {(['all', 'grammar', 'vocabulary'] as const).map((category) => (
                <button type="button" key={category} className={learningCategory === category ? 'active' : ''} onClick={() => { setLearningCategory(category); setLearningTopic(category === 'all' ? '' : category); }}>
                  {category === 'all' ? 'Tất cả' : THEORY_TOPICS[category].label}
                </button>
              ))}
            </div>
            <input className="theory-search" value={learningSearch} onChange={(e) => setLearningSearch(e.target.value)} placeholder="Tìm chủ đề, từ khóa..." />
          </div>

          {selectedMaterial ? (
            selectedMaterial.topicOrPart === 'grammar' ? (
              <GrammarDetailView
                material={selectedMaterial}
                grammarPractice={grammarPractice}
                grammarAnswers={grammarAnswers}
                onSelectAnswer={(answerId, optionKey) =>
                  setGrammarAnswers((current) => ({ ...current, [answerId]: optionKey }))
                }
                onBack={() => setSelectedMaterialId(null)}
                previousId={adjacentMaterialIds.previousId}
                nextId={adjacentMaterialIds.nextId}
                onNavigateMaterial={(id) => setSelectedMaterialId(id)}
              />
            ) : selectedMaterial.topicOrPart === 'vocabulary' ? (
              <VocabularyDetailView
                material={selectedMaterial}
                onBack={() => setSelectedMaterialId(null)}
                previousId={adjacentMaterialIds.previousId}
                nextId={adjacentMaterialIds.nextId}
                onNavigateMaterial={(id) => setSelectedMaterialId(id)}
              />
            ) : (
            <article className="theory-detail-page">
              <button type="button" className="theory-back-btn" onClick={() => setSelectedMaterialId(null)}>← Quay lại danh sách</button>
              <div className="theory-detail-header">
                <div className="theory-topic-topline"><span className={`theory-topic-dot ${THEORY_TOPICS[selectedMaterial.topicOrPart]?.tone ?? 'blue'}`} />{THEORY_TOPICS[selectedMaterial.topicOrPart]?.label ?? selectedMaterial.topicOrPart}</div>
                <h3>{selectedMaterial.title}</h3>
              </div>
              <div className="theory-detail-content">{selectedMaterial.contentText}</div>
              <div className="theory-detail-nav">
                <button type="button" disabled={!adjacentMaterialIds.previousId} onClick={() => setSelectedMaterialId(adjacentMaterialIds.previousId)}>
                  ← Bài trước
                </button>
                <button type="button" disabled={!adjacentMaterialIds.nextId} onClick={() => setSelectedMaterialId(adjacentMaterialIds.nextId)}>
                  Bài tiếp theo →
                </button>
              </div>
            </article>
            )
          ) : (
            <>
              <div className="theory-topic-grid">
                {visibleMaterials.map((material) => {
                  const topic = THEORY_TOPICS[material.topicOrPart];
                  return (
                    <article key={material.id} className="theory-topic-card">
                      <div className="theory-topic-topline"><span className={`theory-topic-dot ${topic?.tone ?? 'blue'}`} />{topic?.label ?? material.topicOrPart}<span className="theory-read-time">Lý thuyết</span></div>
                      <h3>{material.title}</h3>
                      <button type="button" className="theory-open-btn" onClick={() => setSelectedMaterialId(material.id)}>Mở bài học →</button>
                    </article>
                  );
                })}
              </div>
              {visibleMaterials.length === 0 && <div className="card"><p style={{ margin: 0, color: 'var(--text-secondary)' }}>Không tìm thấy chủ đề phù hợp.</p></div>}
            </>
          )}
        </div>
      )}

      {SHOW_TOEIC_PRACTICE_TAB && tab === 'practice' && (
        <div>
          <div
            className="card"
            style={{
              marginBottom: 16,
              display: 'flex',
              flexWrap: 'wrap',
              gap: 12,
              alignItems: 'center',
            }}
          >
            <select
              value={practicePart}
              onChange={(e) => setPracticePart(e.target.value)}
              style={{
                padding: '7px 10px',
                borderRadius: 6,
                border: '1px solid var(--border-color)',
                background: 'var(--bg-surface)',
                color: 'var(--text-primary)',
              }}
            >
              <option value="">Tất cả Parts (1–7)</option>
              {TOEIC_PARTS.map((p) => (
                <option key={p.id} value={p.id}>
                  {p.label}
                </option>
              ))}
            </select>

            <label style={{ display: 'flex', alignItems: 'center', gap: 6, cursor: 'pointer' }}>
              <input
                type="checkbox"
                checked={bookmarkedOnly}
                onChange={(e) => setBookmarkedOnly(e.target.checked)}
              />
              <span>Chỉ câu đã đánh dấu</span>
            </label>

            <label style={{ display: 'flex', alignItems: 'center', gap: 6, cursor: 'pointer' }}>
              <input
                type="checkbox"
                checked={incorrectOnly}
                onChange={(e) => setIncorrectOnly(e.target.checked)}
              />
              <span>Chỉ câu hay sai</span>
            </label>
          </div>

          <PracticeRunner questions={questions} onToggleBookmark={handleToggleBookmark} />
        </div>
      )}

      {tab === 'games' && (
        <ToeicMiniGames
          materials={allTheoryMaterials}
          part5Questions={grammarPracticeQuestions}
        />
      )}

      {tab === 'bank' && (
        <div>
          {examError && (
            <div className="alert-box danger" style={{ marginBottom: 16 }}>
              {examError}
            </div>
          )}

          <div
            className="alert-box info"
            style={{ marginBottom: 16 }}
          >
            <strong>Lưu ý:</strong> Ngân hàng đề hiện chỉ hỗ trợ phần Đọc hiểu (<strong>Part 5, Part 6, Part 7</strong>). Phần Nghe (Part 1–4) chưa được hỗ trợ trong ngân hàng đề.
          </div>

          <div
            className="card"
            style={{
              marginBottom: 16,
              display: 'flex',
              justifyContent: 'space-between',
              alignItems: 'center',
              flexWrap: 'wrap',
              gap: 10,
            }}
          >
            <div>
              <strong>Luyện tập Reading (Part 5 – 6 – 7)</strong>
              <span style={{ marginLeft: 10, fontSize: 13, color: 'var(--text-secondary)' }}>
                Đã hoàn thành: {toeicSets.filter((s) => s.lastAttempt !== null).length} / {toeicSets.length} đề
              </span>
            </div>

            <div className="theory-filter-tabs">
              {(
                [
                  { id: 'all', label: 'Tất cả' },
                  { id: 'todo', label: 'Chưa làm' },
                  { id: 'done', label: 'Đã làm' },
                ] as const
              ).map((f) => (
                <button
                  key={f.id}
                  type="button"
                  className={bankFilter === f.id ? 'active' : ''}
                  onClick={() => setBankFilter(f.id)}
                >
                  {f.label}
                </button>
              ))}
            </div>
          </div>

          <div className="card-grid">
            {toeicSets
              .filter((s) => {
                if (bankFilter === 'todo') return s.lastAttempt === null;
                if (bankFilter === 'done') return s.lastAttempt !== null;
                return true;
              })
              .map((s) => (
                <div key={s.setCode} className="card" style={{ display: 'flex', flexDirection: 'column', gap: 10 }}>
                  <div style={{ display: 'flex', justifyContent: 'space-between', alignItems: 'center', gap: 8 }}>
                    <span className="badge">Part 5–7</span>
                    <span
                      className="badge"
                      style={{
                        background: s.lastAttempt ? 'var(--success-soft)' : 'var(--bg-surface-muted)',
                        color: s.lastAttempt ? 'var(--success)' : 'var(--text-muted)',
                      }}
                    >
                      {s.lastAttempt
                        ? `Đã làm • ${s.lastAttempt.rawScore}/${s.lastAttempt.totalQuestions}`
                        : 'Chưa làm'}
                    </span>
                  </div>

                  <h3 style={{ margin: 0, fontSize: 16 }}>{s.title}</h3>
                  <p style={{ margin: 0, fontSize: 13, color: 'var(--text-secondary)' }}>
                    {s.questionCount} câu (Part 5: {s.part5Count} • Part 6: {s.part6Count} • Part 7: {s.part7Count}) • {Math.round(s.durationSeconds / 60)} phút
                  </p>

                  <div style={{ display: 'flex', gap: 8, marginTop: 'auto', paddingTop: 6 }}>
                    <button
                      type="button"
                      className="btn btn-primary"
                      onClick={async () => {
                        if (!window.studyDesk) return;
                        setExamError(null);
                        try {
                          const session = await window.studyDesk.exam.startToeicSet(s.setCode);
                          onStartExam(session);
                        } catch (err) {
                          setExamError(
                            err instanceof Error ? err.message : 'Không thể mở đề thi này.'
                          );
                        }
                      }}
                    >
                      {s.lastAttempt ? 'Làm lại đề' : 'Làm đề ngay'}
                    </button>
                    {s.lastAttempt && (
                      <button
                        type="button"
                        className="btn"
                        onClick={() => handleOpenHistoryDetail(s.lastAttempt!.sessionId)}
                      >
                        Xem lại
                      </button>
                    )}
                  </div>
                </div>
              ))}
          </div>
        </div>
      )}

      {tab === 'history' && (() => {
        const totalDurationMs = history.reduce(
          (sum, item) => sum + Math.max(0, item.completedAt - item.startedAt),
          0
        );
        const totalCorrect = history.reduce((sum, item) => sum + item.rawScore, 0);
        const totalQuestions = history.reduce((sum, item) => sum + item.totalQuestions, 0);
        const avgAccuracy = totalQuestions > 0 ? Math.round((totalCorrect / totalQuestions) * 100) : 0;

        return (
          <div style={{ display: 'flex', flexDirection: 'column', gap: 16 }}>
            <div className="qz-stat-grid">
              <div className="card">
                <div style={{ fontSize: 13, color: 'var(--text-secondary)' }}>Tổng số bài đã làm</div>
                <div style={{ fontSize: 24, fontWeight: 700, marginTop: 4 }}>{history.length}</div>
              </div>
              <div className="card">
                <div style={{ fontSize: 13, color: 'var(--text-secondary)' }}>Điểm tổng / Độ chính xác</div>
                <div style={{ fontSize: 24, fontWeight: 700, marginTop: 4 }}>
                  {totalCorrect}/{totalQuestions} ({avgAccuracy}%)
                </div>
              </div>
              <div className="card">
                <div style={{ fontSize: 13, color: 'var(--text-secondary)' }}>Tổng thời gian làm bài</div>
                <div style={{ fontSize: 24, fontWeight: 700, marginTop: 4 }}>
                  {formatDurationMs(totalDurationMs)}
                </div>
              </div>
            </div>

            <div className="card">
              <h3 style={{ marginTop: 0, marginBottom: 12, fontSize: 16 }}>Lịch sử làm bài</h3>
              {history.length === 0 ? (
                <p style={{ margin: 0, color: 'var(--text-secondary)' }}>
                  Chưa có lịch sử làm bài TOEIC nào.
                </p>
              ) : (
                <div style={{ display: 'flex', flexDirection: 'column', gap: 10 }}>
                  {history.map((item) => {
                    const durationMs = Math.max(0, item.completedAt - item.startedAt);
                    return (
                      <div
                        key={item.id}
                        style={{
                          display: 'flex',
                          justifyContent: 'space-between',
                          alignItems: 'center',
                          padding: '10px 12px',
                          border: '1px solid var(--border-color)',
                          borderRadius: 6,
                          gap: 12,
                        }}
                      >
                        <div>
                          <div style={{ display: 'flex', alignItems: 'center', gap: 10, flexWrap: 'wrap' }}>
                            <strong>{item.mode === 'official' ? 'Bài thi chuẩn' : 'Luyện tập Reading'}</strong>
                            <span className="badge">
                              Điểm: {item.rawScore}/{item.totalQuestions}
                            </span>
                            <span style={{ fontSize: 13, color: 'var(--text-secondary)' }}>
                              ⏱ Thời gian làm: {formatDurationMs(durationMs)}
                            </span>
                          </div>
                          <div style={{ fontSize: 12, color: 'var(--text-muted)', marginTop: 4 }}>
                            {new Date(item.completedAt).toLocaleString('vi-VN')}
                          </div>
                        </div>
                        <button
                          type="button"
                          className="btn"
                          onClick={() => handleOpenHistoryDetail(item.id)}
                        >
                          Xem lại
                        </button>
                      </div>
                    );
                  })}
                </div>
              )}
            </div>
          </div>
        );
      })()}
    </div>
  );
};
