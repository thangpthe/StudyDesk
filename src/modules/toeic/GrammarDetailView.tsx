import React, { useState } from 'react';
import { LearningMaterial } from '@/shared/types/app';
import { formatGrammarSections, GrammarPracticeItem } from './ToeicPage';
import { buildQuestionTutorExplanation } from './tutorExplanation';
import { TutorExplanationBox } from './TutorExplanationBox';

type GrammarNavKey = 'usage' | 'formula' | 'examples' | 'mistakes';

interface GrammarDetailData {
  subtitle: string;
  objectives: string[];
  coreRule: string;
  formula: string;
  examples: string;
  tip: string;
  mistakes: Array<{ wrong: string; right: string }>;
}

const GRAMMAR_PILLS: Array<{ key: GrammarNavKey; label: string; targetId: string }> = [
  { key: 'usage', label: '1. Khi nào dùng', targetId: 'grammar-sec-usage' },
  { key: 'formula', label: '2. Công thức', targetId: 'grammar-sec-formula' },
  { key: 'examples', label: '3. Ví dụ', targetId: 'grammar-sec-examples' },
  { key: 'mistakes', label: '4. Lỗi thường gặp', targetId: 'grammar-sec-mistakes' },
];

function parseGrammarDetail(content: string): GrammarDetailData {
  const normalized = content.replace(/\\n/g, '\n').replace(/\r\n?/g, '\n');
  const sections = formatGrammarSections(normalized);

  const findSection = (labels: string[]) =>
    sections.find((s) => labels.includes(s.label.toLowerCase()))?.text ?? '';

  const coreRule =
    findSection(['quy tắc', 'khi nào dùng', 'giải thích']) ||
    sections[0]?.text ||
    normalized;
  const formula = findSection(['cấu trúc', 'công thức']);
  const examples = findSection(['ví dụ']);
  const tip =
    findSection(['mẹo', 'lưu ý', 'điểm cần nhớ']) ||
    'Quan sát kỹ dấu hiệu thời gian, từ loại và cấu trúc xung quanh chỗ trống trong câu Part 5.';

  // Trích xuất cặp lỗi thường gặp từ Sai:/Đúng: hoặc ✗/✓
  const mistakes: Array<{ wrong: string; right: string }> = [];
  const chunks = normalized.split(/\n\s*\n/);
  for (const chunk of chunks) {
    const wrong = chunk.match(/(?:Sai:|✗)\s*(.+)/)?.[1]?.trim();
    const right = chunk.match(/(?:Đúng:|✓)\s*(.+)/)?.[1]?.trim();
    if (wrong && right) {
      mistakes.push({ wrong, right });
    }
  }

  // Trích xuất mục tiêu bài học nếu có trong nội dung
  const objMatch = normalized.match(/Mục tiêu\s*[:：]\s*([\s\S]*?)(?:\n\s*\n|$)/i);
  const parsedObjectives = objMatch
    ? objMatch[1]
        .split('\n')
        .map((l) => l.replace(/^[-•✓*]\s*/, '').trim())
        .filter(Boolean)
    : [];

  const objectives =
    parsedObjectives.length > 0
      ? parsedObjectives
      : [
          'Nhận biết dấu hiệu nhận biết trong câu',
          'Chọn đúng cấu trúc ngữ pháp trong Part 5–6',
          'Tránh các lỗi nhầm lẫn thường gặp khi làm bài',
        ];

  return {
    subtitle: 'Kiến thức trọng tâm thường gặp trong TOEIC Part 5–6',
    objectives,
    coreRule,
    formula,
    examples,
    tip,
    mistakes,
  };
}

interface GrammarDetailViewProps {
  material: LearningMaterial;
  grammarPractice: GrammarPracticeItem[];
  grammarAnswers: Record<string, string>;
  onSelectAnswer: (answerId: string, optionKey: string) => void;
  onBack: () => void;
  previousId: string | null;
  nextId: string | null;
  onNavigateMaterial: (id: string) => void;
}

export const GrammarDetailView: React.FC<GrammarDetailViewProps> = ({
  material,
  grammarPractice,
  grammarAnswers,
  onSelectAnswer,
  onBack,
  previousId,
  nextId,
  onNavigateMaterial,
}) => {
  const [activePill, setActivePill] = useState<GrammarNavKey>('usage');
  const detail = parseGrammarDetail(material.contentText);

  const displayTitle = /^grammar\s*:/i.test(material.title)
    ? material.title
    : `Grammar: ${material.title}`;

  const handlePillClick = (pill: { key: GrammarNavKey; targetId: string }) => {
    setActivePill(pill.key);
    const el = document.getElementById(pill.targetId);
    el?.scrollIntoView({ behavior: 'smooth', block: 'nearest' });
  };

  return (
    <article className="theory-detail-page grammar-detail-redesign">
      <button type="button" className="theory-back-btn" onClick={onBack}>
        ← Grammar
      </button>

      {/* Header */}
      <header className="grammar-detail-header">
        <div className="grammar-detail-title-row">
          <h3>{displayTitle}</h3>
          <span className="grammar-part-badge">Part 5–6</span>
        </div>
        <p className="grammar-detail-subtitle">{detail.subtitle}</p>
      </header>

      {/* Mục tiêu bài học */}
      <section className="grammar-objectives-card">
        <h4>Mục tiêu bài học</h4>
        <ul>
          {detail.objectives.map((obj, idx) => (
            <li key={idx}>
              <span className="grammar-check-icon" aria-hidden="true">✓</span>
              <span>{obj}</span>
            </li>
          ))}
        </ul>
      </section>

      {/* 4 Pill Tabs */}
      <nav className="grammar-pill-nav" aria-label="Điều hướng nội dung bài học">
        {GRAMMAR_PILLS.map((pill) => (
          <button
            key={pill.key}
            type="button"
            className={`grammar-pill-btn ${activePill === pill.key ? 'active' : ''}`}
            onClick={() => handlePillClick(pill)}
          >
            {pill.label}
          </button>
        ))}
      </nav>

      {/* 1. Quy tắc cốt lõi */}
      <section id="grammar-sec-usage" className="grammar-core-box">
        <h4>1. QUY TẮC CỐT LÕI</h4>
        <p>{detail.coreRule}</p>
      </section>

      {/* Công thức */}
      {detail.formula && (
        <section id="grammar-sec-formula" className="grammar-block">
          <h4>CÔNG THỨC</h4>
          <div className="grammar-formula-box">{detail.formula}</div>
        </section>
      )}

      {/* Ví dụ TOEIC */}
      {detail.examples && (
        <section id="grammar-sec-examples" className="grammar-block">
          <h4>VÍ DỤ TOEIC</h4>
          <div className="grammar-example-box">{detail.examples}</div>
        </section>
      )}

      {/* Mẹo làm Part 5 */}
      <section className="grammar-block">
        <h4>MẸO LÀM PART 5</h4>
        <div className="grammar-tip-box">{detail.tip}</div>
      </section>

      {/* Lỗi thường gặp */}
      <section id="grammar-sec-mistakes" className="grammar-block">
        <h4>LỖI THƯỜNG GẶP</h4>
        {detail.mistakes.length > 0 ? (
          <div className="grammar-mistake-list">
            {detail.mistakes.map((m, i) => (
              <div key={i} className="grammar-mistake-pair">
                <div className="grammar-mistake-wrong">
                  <span aria-hidden="true">✗</span> {m.wrong}
                </div>
                <div className="grammar-mistake-right">
                  <span aria-hidden="true">✓</span> {m.right}
                </div>
              </div>
            ))}
          </div>
        ) : (
          <p className="grammar-muted-note">
            Chú ý kiểm tra thì động từ, sự hòa hợp chủ–vị và từ loại trước/sau chỗ trống để tránh bẫy gây nhiễu.
          </p>
        )}
      </section>

      {/* Practice giữ nguyên đã thiết kế */}
      <section className="grammar-practice">
        <div className="grammar-practice-header">
          <div>
            <span className="theory-eyebrow">PRACTICE</span>
            <h3>Bài tập vận dụng</h3>
          </div>
          <strong>{Math.min(grammarPractice.length, 20)} câu</strong>
        </div>
        {grammarPractice.slice(0, 20).map((item, index) => {
          const answerId = `${material.id}-${item.id}`;
          const selectedAnswer = grammarAnswers[answerId];
          return (
            <div key={answerId} className="grammar-question">
              <div className="grammar-question-title">
                <span>{index + 1}</span>
                <strong>{item.prompt}</strong>
              </div>
              <div className="grammar-options">
                {item.options.map((option) => (
                  <button
                    type="button"
                    key={option.key}
                    className={`grammar-option ${
                      selectedAnswer
                        ? option.key === item.correctKey
                          ? 'correct'
                          : option.key === selectedAnswer
                            ? 'wrong'
                            : ''
                        : ''
                    }`}
                    onClick={() => onSelectAnswer(answerId, option.key)}
                  >
                    <b>{option.key}</b>
                    {option.text}
                  </button>
                ))}
              </div>
              {selectedAnswer && (
                <div style={{ marginLeft: 36, marginTop: 10 }}>
                  <p className="grammar-answer-note" style={{ marginLeft: 0 }}>
                    <strong>{selectedAnswer === item.correctKey ? 'Đúng.' : 'Chưa đúng.'}</strong>
                  </p>
                  <TutorExplanationBox
                    tutor={buildQuestionTutorExplanation({
                      questionText: item.prompt,
                      options: item.options,
                      correctKey: item.correctKey,
                      explanation: item.explanation,
                    })}
                  />
                </div>
              )}
            </div>
          );
        })}
        {grammarPractice.length === 0 && (
          <p className="grammar-empty-practice">Đang tải bài tập Part 5...</p>
        )}
      </section>

      {/* Điều hướng bài trước / bài tiếp theo */}
      <div className="theory-detail-nav">
        <button
          type="button"
          disabled={!previousId}
          onClick={() => previousId && onNavigateMaterial(previousId)}
        >
          ← Bài trước
        </button>
        <button
          type="button"
          disabled={!nextId}
          onClick={() => nextId && onNavigateMaterial(nextId)}
        >
          Bài tiếp theo →
        </button>
      </div>
    </article>
  );
};
