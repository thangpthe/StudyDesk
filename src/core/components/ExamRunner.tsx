import React, { useEffect, useState } from 'react';
import { ExamSessionView } from '@/shared/types/app';

interface ExamRunnerProps {
  session: ExamSessionView;
  onSessionUpdated: (updated: ExamSessionView) => void;
  onCompleted: (completed: ExamSessionView) => void;
}

function formatSeconds(msRemaining: number): string {
  const totalSec = Math.max(0, Math.floor(msRemaining / 1000));
  const hrs = Math.floor(totalSec / 3600);
  const mins = Math.floor((totalSec % 3600) / 60);
  const secs = totalSec % 60;
  if (hrs > 0) {
    return `${String(hrs).padStart(2, '0')}:${String(mins).padStart(2, '0')}:${String(secs).padStart(2, '0')}`;
  }
  return `${String(mins).padStart(2, '0')}:${String(secs).padStart(2, '0')}`;
}

export const ExamRunner: React.FC<ExamRunnerProps> = ({
  session,
  onSessionUpdated,
  onCompleted,
}) => {
  const [currentIndex, setCurrentIndex] = useState(session.currentQuestionIndex || 0);
  const [nowMs, setNowMs] = useState(Date.now());
  const [submitting, setSubmitting] = useState(false);

  const targetExpiry =
    session.module === 'toeic' && session.sectionExpiresAt
      ? session.sectionExpiresAt
      : session.expiresAt;

  useEffect(() => {
    const timer = setInterval(() => {
      const currentNow = Date.now();
      setNowMs(currentNow);
      if (currentNow >= session.expiresAt && !submitting) {
        clearInterval(timer);
        handleSubmit(true);
      } else if (
        session.module === 'toeic' &&
        session.currentSection === 'listening' &&
        session.sectionExpiresAt &&
        currentNow >= session.sectionExpiresAt &&
        !submitting
      ) {
        handleNextSection();
      }
    }, 1000);
    return () => clearInterval(timer);
  }, [session.id, session.expiresAt, session.sectionExpiresAt, session.currentSection]);

  const currentQ = session.questions[Math.min(currentIndex, session.questions.length - 1)];
  const remainingMs = Math.max(0, targetExpiry - nowMs);

  const handleSelectOption = async (key: string) => {
    if (!window.studyDesk) return;
    await window.studyDesk.exam.saveAnswer(session.id, currentQ.questionIndex, key);
    const updatedQuestions = session.questions.map((q) =>
      q.questionIndex === currentQ.questionIndex
        ? { ...q, selectedKey: key, answeredAt: Date.now() }
        : q
    );
    onSessionUpdated({ ...session, questions: updatedQuestions });
  };

  const handleToggleMark = async () => {
    if (!window.studyDesk) return;
    const marked = await window.studyDesk.exam.toggleMark(session.id, currentQ.questionIndex);
    const updatedQuestions = session.questions.map((q) =>
      q.questionIndex === currentQ.questionIndex ? { ...q, isMarkedReview: marked } : q
    );
    onSessionUpdated({ ...session, questions: updatedQuestions });
  };

  const handleSpeak = () => {
    if (!('speechSynthesis' in window)) return;
    window.speechSynthesis.cancel();
    const utterance = new SpeechSynthesisUtterance(snap.questionText);
    utterance.lang = 'en-US';
    window.speechSynthesis.speak(utterance);
  };

  const handleNextSection = async () => {
    if (!window.studyDesk) return;
    const updated = await window.studyDesk.exam.nextSection(session.id);
    onSessionUpdated(updated);
    setCurrentIndex(updated.currentQuestionIndex);
  };

  const handleSubmit = async (auto = false) => {
    if (!window.studyDesk || submitting) return;
    if (!auto) {
      const unanswered = session.questions.filter((q) => !q.selectedKey).length;
      const msg =
        unanswered > 0
          ? `Bạn còn ${unanswered} câu chưa trả lời. Bạn có chắc chắn muốn nộp bài không?`
          : 'Bạn có chắc chắn muốn nộp bài thi ngay bây giờ?';
      if (!window.confirm(msg)) return;
    }
    setSubmitting(true);
    try {
      const completed = await window.studyDesk.exam.submit(session.id);
      onCompleted(completed);
    } finally {
      setSubmitting(false);
    }
  };

  const snap = currentQ.snapshot;
  const isToeicListening =
    session.module === 'toeic' && session.currentSection === 'listening';

  return (
    <div>
      <div
        className="card"
        style={{
          display: 'flex',
          justifyContent: 'space-between',
          alignItems: 'center',
          marginBottom: 16,
          padding: '12px 18px',
        }}
      >
        <div>
          <strong>
            Thi thử TOEIC L&R —{' '}
            {session.mode === 'official' ? 'Chế độ Chuẩn' : 'Chế độ Tự chọn'}
          </strong>
          {session.currentSection && (
            <span className="badge" style={{ marginLeft: 10 }}>
              Phần: {session.currentSection === 'listening' ? 'Listening' : 'Reading'}
            </span>
          )}
        </div>

        <div style={{ display: 'flex', alignItems: 'center', gap: 14 }}>
          <span
            style={{
              fontSize: 18,
              fontWeight: 700,
              color: remainingMs < 60_000 ? 'var(--danger)' : 'var(--accent)',
            }}
          >
            ⏱ {formatSeconds(remainingMs)}
          </span>
          {isToeicListening && (
            <button type="button" className="btn" onClick={handleNextSection}>
              Chuyển sang Reading →
            </button>
          )}
          <button
            type="button"
            className="btn btn-primary"
            disabled={submitting}
            onClick={() => handleSubmit(false)}
          >
            Nộp bài
          </button>
        </div>
      </div>

      <div className="exam-layout">
        <div className="card">
          <div style={{ display: 'flex', justifyContent: 'space-between', marginBottom: 12 }}>
            <span className="badge">
              Câu {currentQ.questionIndex + 1} / {session.questions.length}
            </span>
            <button type="button" className="btn" onClick={handleToggleMark}>
              {currentQ.isMarkedReview ? '⚑ Đã đánh dấu xem lại' : '⚐ Đánh dấu xem lại'}
            </button>
          </div>

          {snap.module === 'toeic' && snap.topicOrPart.startsWith('part') && (
            <div className="alert-box info" style={{ marginBottom: 12 }}>
              <strong>
                {snap.topicOrPart === 'part1' && 'Part 1 — Photographs'}
                {snap.topicOrPart === 'part2' && 'Part 2 — Question-Response'}
                {snap.topicOrPart === 'part3' && 'Part 3 — Conversations'}
                {snap.topicOrPart === 'part4' && 'Part 4 — Talks'}
                {snap.topicOrPart === 'part5' && 'Part 5 — Incomplete Sentences'}
                {snap.topicOrPart === 'part6' && 'Part 6 — Text Completion'}
                {snap.topicOrPart === 'part7' && 'Part 7 — Reading Comprehension'}
              </strong>
              <div style={{ marginTop: 4, fontSize: 13 }}>
                {snap.topicOrPart === 'part1' && 'Nhìn hình và chọn câu mô tả chính xác nhất.'}
                {snap.topicOrPart === 'part2' && 'Nghe câu hỏi và chọn câu trả lời phù hợp nhất.'}
                {snap.topicOrPart === 'part3' && 'Nghe đoạn hội thoại, sau đó trả lời các câu hỏi trong cùng nhóm.'}
                {snap.topicOrPart === 'part4' && 'Nghe bài nói, sau đó trả lời các câu hỏi trong cùng nhóm.'}
                {snap.topicOrPart === 'part5' && 'Chọn từ hoặc cụm từ đúng nhất để hoàn thành câu.'}
                {snap.topicOrPart === 'part6' && 'Đọc đoạn văn và chọn đáp án đúng nhất cho từng chỗ trống (từ vựng, ngữ pháp hoặc cả câu văn).'}
                {snap.topicOrPart === 'part7' && 'Đọc kỹ văn bản/tài liệu và chọn câu trả lời đúng nhất cho các câu hỏi bên dưới.'}
              </div>
            </div>
          )}

          {snap.listeningTranscript && (snap.topicOrPart === 'part3' || snap.topicOrPart === 'part4') && (
            <div className="alert-box" style={{ whiteSpace: 'pre-wrap', marginBottom: 12 }}>
              <strong>{snap.listeningGroupId ? `Nhóm ${snap.listeningGroupId}` : 'Nội dung nghe'}</strong>
              <div style={{ marginTop: 6 }}>{snap.listeningTranscript}</div>
            </div>
          )}

          {snap.passageContent && (
            <div className="alert-box info" style={{ whiteSpace: 'pre-wrap' }}>
              {snap.passageTitle && <strong>{snap.passageTitle}{'\n'}</strong>}
              {snap.passageContent}
            </div>
          )}

          {(snap.passageAudioPath || snap.audioPath) && (
            <div style={{ marginBottom: 12 }}>
              <audio
                controls
                controlsList={session.mode === 'official' ? 'nodownload noplaybackrate' : undefined}
                src={`studydesk-media://${snap.passageAudioPath || snap.audioPath}`}
                style={{ width: '100%' }}
              />
            </div>
          )}

          {snap.imagePath && (
            <div style={{ marginBottom: 12 }}>
              <img
                src={`studydesk-media://${snap.imagePath}`}
                alt="Hình minh họa câu hỏi"
                style={{ maxWidth: '100%', maxHeight: 280, borderRadius: 6 }}
              />
            </div>
          )}

          <p style={{ fontSize: 16, fontWeight: 600, margin: '8px 0 14px' }}>
            {snap.questionText}
          </p>

          {snap.topicOrPart === 'part2' && (
            <button type="button" className="btn" onClick={handleSpeak} style={{ marginBottom: 12 }}>
              🔊 Nghe câu hỏi Part 2
            </button>
          )}

          <div className="option-list">
            {snap.options.map((opt) => (
              <button
                key={opt.key}
                type="button"
                className={`option-item ${currentQ.selectedKey === opt.key ? 'selected' : ''}`}
                onClick={() => handleSelectOption(opt.key)}
              >
                <strong>{opt.key}.</strong>
                <span>{opt.text}</span>
              </button>
            ))}
          </div>

          <div style={{ display: 'flex', justifyContent: 'space-between', marginTop: 16 }}>
            <button
              type="button"
              className="btn"
              disabled={currentIndex === 0}
              onClick={() => setCurrentIndex((i) => Math.max(0, i - 1))}
            >
              ← Câu trước
            </button>
            <button
              type="button"
              className="btn"
              disabled={currentIndex >= session.questions.length - 1}
              onClick={() => setCurrentIndex((i) => Math.min(session.questions.length - 1, i + 1))}
            >
              Câu tiếp →
            </button>
          </div>
        </div>

        <div className="card">
          <p className="card-title">Danh sách câu hỏi</p>
          <div className="question-grid">
            {session.questions.map((q) => {
              let cls = 'q-nav-btn';
              if (q.questionIndex === currentQ.questionIndex) cls += ' current';
              if (q.isMarkedReview) cls += ' marked';
              else if (q.selectedKey) cls += ' answered';

              return (
                <button
                  key={q.id}
                  type="button"
                  className={cls}
                  onClick={() => setCurrentIndex(q.questionIndex)}
                >
                  {q.questionIndex + 1}
                </button>
              );
            })}
          </div>
          <p style={{ fontSize: 12, color: 'var(--text-muted)', marginTop: 12, marginBottom: 0 }}>
            Đã trả lời: {session.questions.filter((q) => q.selectedKey).length} /{' '}
            {session.questions.length}
          </p>
        </div>
      </div>
    </div>
  );
};
