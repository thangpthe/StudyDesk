import React, { useEffect, useState } from 'react';
import { PracticeSubmitResult, QuestionItem } from '@/shared/types/app';
import { buildQuestionTutorExplanation } from '@/modules/toeic/tutorExplanation';
import { TutorExplanationBox } from '@/modules/toeic/TutorExplanationBox';

interface PracticeRunnerProps {
  questions: QuestionItem[];
  onToggleBookmark: (questionId: string, next: boolean) => void;
}

export const PracticeRunner: React.FC<PracticeRunnerProps> = ({
  questions,
  onToggleBookmark,
}) => {
  const [index, setIndex] = useState(0);
  const [selectedKey, setSelectedKey] = useState<string | null>(null);
  const [result, setResult] = useState<PracticeSubmitResult | null>(null);
  const [submitting, setSubmitting] = useState(false);

  useEffect(() => {
    setIndex(0);
    setSelectedKey(null);
    setResult(null);
  }, [questions]);

  if (questions.length === 0) {
    return (
      <div className="card">
        <p style={{ margin: 0, color: 'var(--text-secondary)' }}>
          Không có câu hỏi nào trong bộ lọc hiện tại.
        </p>
      </div>
    );
  }

  const current = questions[Math.min(index, questions.length - 1)];

  const handleCheckAnswer = async () => {
    if (!selectedKey || !window.studyDesk) return;
    setSubmitting(true);
    try {
      const res = await window.studyDesk.practice.submitAnswer(current.id, selectedKey);
      setResult(res);
    } finally {
      setSubmitting(false);
    }
  };

  const handleRetry = () => {
    setSelectedKey(null);
    setResult(null);
  };

  const handleGoTo = (nextIndex: number) => {
    setIndex(nextIndex);
    setSelectedKey(null);
    setResult(null);
  };

  const handleBookmark = async () => {
    if (!window.studyDesk) return;
    const next = await window.studyDesk.practice.toggleBookmark(current.id);
    onToggleBookmark(current.id, next);
  };

  const handleSpeak = () => {
    if (!('speechSynthesis' in window)) return;
    window.speechSynthesis.cancel();
    const utterance = new SpeechSynthesisUtterance(current.questionText);
    utterance.lang = 'en-US';
    window.speechSynthesis.speak(utterance);
  };

  return (
    <div className="card">
      <div style={{ display: 'flex', justifyContent: 'space-between', alignItems: 'center', marginBottom: 12 }}>
        <div style={{ display: 'flex', gap: 8, alignItems: 'center' }}>
          <span className="badge">
            Câu {index + 1} / {questions.length}
          </span>
          {current.isCritical && (
            <span className="badge" style={{ background: 'var(--danger-soft)', color: 'var(--danger)' }}>
              Câu điểm liệt
            </span>
          )}
        </div>
        <button type="button" className="btn" onClick={handleBookmark}>
          {current.isBookmarked ? '★ Đã đánh dấu' : '☆ Đánh dấu'}
        </button>
      </div>

      {current.module === 'toeic' && current.topicOrPart.startsWith('part') && (
        <div className="alert-box info" style={{ marginBottom: 12 }}>
          <strong>
            {current.topicOrPart === 'part1' && 'Part 1 — Photographs'}
            {current.topicOrPart === 'part2' && 'Part 2 — Question-Response'}
            {current.topicOrPart === 'part3' && 'Part 3 — Conversations'}
            {current.topicOrPart === 'part4' && 'Part 4 — Talks'}
          </strong>
          <div style={{ marginTop: 4, fontSize: 13 }}>
            {current.topicOrPart === 'part1' && 'Nhìn hình và chọn câu mô tả chính xác nhất.'}
            {current.topicOrPart === 'part2' && 'Nghe câu hỏi và chọn câu trả lời phù hợp nhất.'}
            {current.topicOrPart === 'part3' && 'Nghe đoạn hội thoại, sau đó trả lời các câu hỏi trong cùng nhóm.'}
            {current.topicOrPart === 'part4' && 'Nghe bài nói, sau đó trả lời các câu hỏi trong cùng nhóm.'}
          </div>
        </div>
      )}

      {current.listeningTranscript && (current.topicOrPart === 'part3' || current.topicOrPart === 'part4') && (
        <div className="alert-box" style={{ whiteSpace: 'pre-wrap', marginBottom: 12 }}>
          <strong>{current.listeningGroupId ? `Nhóm ${current.listeningGroupId}` : 'Nội dung nghe'}</strong>
          <div style={{ marginTop: 6 }}>{current.listeningTranscript}</div>
        </div>
      )}

      {current.passageContent && (
        <div className="alert-box info" style={{ whiteSpace: 'pre-wrap' }}>
          {current.passageTitle && <strong>{current.passageTitle}{'\n'}</strong>}
          {current.passageContent}
        </div>
      )}

      {(current.passageAudioPath || current.audioPath) && (
        <div style={{ marginBottom: 12 }}>
          <audio
            controls
            src={`studydesk-media://${current.passageAudioPath || current.audioPath}`}
            style={{ width: '100%' }}
          />
        </div>
      )}

      {current.imagePath && (
        <div style={{ marginBottom: 12 }}>
          <img
            src={`studydesk-media://${current.imagePath}`}
            alt="Hình minh họa câu hỏi"
            style={{ maxWidth: '100%', maxHeight: 280, borderRadius: 6 }}
          />
        </div>
      )}

      <p style={{ fontSize: 16, fontWeight: 600, margin: '8px 0 14px' }}>
        {current.questionText}
      </p>

      {current.topicOrPart === 'part2' && (
        <button type="button" className="btn" onClick={handleSpeak} style={{ marginBottom: 12 }}>
          🔊 Nghe câu hỏi Part 2
        </button>
      )}

      <div className="option-list">
        {current.options.map((opt) => {
          let cls = 'option-item';
          if (result) {
            if (opt.key === result.correctKey) cls += ' correct';
            else if (opt.key === selectedKey && !result.isCorrect) cls += ' wrong';
          } else if (opt.key === selectedKey) {
            cls += ' selected';
          }

          return (
            <button
              key={opt.key}
              type="button"
              className={cls}
              disabled={Boolean(result)}
              onClick={() => setSelectedKey(opt.key)}
            >
              <strong>{opt.key}.</strong>
              <span>{opt.text}</span>
            </button>
          );
        })}
      </div>

      {result && (
        <div className={`alert-box ${result.isCorrect ? 'success' : 'danger'}`}>
          <strong>
            {result.isCorrect
              ? 'Chính xác!'
              : `Chưa chính xác. Đáp án đúng là ${result.correctKey}.`}
          </strong>
          {current.module === 'toeic' ? (
            <TutorExplanationBox
              tutor={buildQuestionTutorExplanation({
                questionText: current.questionText,
                options: current.options,
                correctKey: result.correctKey,
                explanation: result.explanation,
              })}
            />
          ) : (
            result.explanation && (
              <p style={{ margin: '6px 0 0' }}>{result.explanation}</p>
            )
          )}
          {!result.isCorrect && (
            <p style={{ margin: '6px 0 0', fontSize: 12 }}>
              Câu hỏi này đã được ghi nhận vào Sổ tay lỗi sai.
            </p>
          )}
        </div>
      )}

      <div style={{ display: 'flex', justifyContent: 'space-between', marginTop: 16, gap: 10 }}>
        <div style={{ display: 'flex', gap: 8 }}>
          <button
            type="button"
            className="btn"
            disabled={index === 0}
            onClick={() => handleGoTo(index - 1)}
          >
            ← Câu trước
          </button>
          <button
            type="button"
            className="btn"
            disabled={index >= questions.length - 1}
            onClick={() => handleGoTo(index + 1)}
          >
            Câu tiếp →
          </button>
        </div>

        <div style={{ display: 'flex', gap: 8 }}>
          {!result ? (
            <button
              type="button"
              className="btn btn-primary"
              disabled={!selectedKey || submitting}
              onClick={handleCheckAnswer}
            >
              Kiểm tra đáp án
            </button>
          ) : (
            <button type="button" className="btn" onClick={handleRetry}>
              Làm lại câu này
            </button>
          )}
        </div>
      </div>
    </div>
  );
};
