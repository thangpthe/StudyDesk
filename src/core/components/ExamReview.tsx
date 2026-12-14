import React from 'react';
import { ExamSessionView } from '@/shared/types/app';

interface ExamReviewProps {
  session: ExamSessionView;
  onClose: () => void;
}

export const ExamReview: React.FC<ExamReviewProps> = ({ session, onClose }) => {
  const total = session.questions.length;
  const raw = session.rawScore ?? 0;

  return (
    <div>
      <div className="card" style={{ marginBottom: 16 }}>
        <div style={{ display: 'flex', justifyContent: 'space-between', alignItems: 'center' }}>
          <div>
            <h3 style={{ margin: '0 0 4px' }}>
              Kết quả bài thi TOEIC L&R (
              {session.mode === 'official' ? 'Chuẩn' : 'Tự chọn'})
            </h3>
            <p style={{ margin: 0, color: 'var(--text-secondary)', fontSize: 13 }}>
              Phiên bản dữ liệu: {session.datasetVersion}
              {session.examRuleVersion ? ` • Quy chuẩn: ${session.examRuleVersion}` : ''}
            </p>
          </div>
          <button type="button" className="btn" onClick={onClose}>
            Đóng
          </button>
        </div>

        <div className="card-grid" style={{ marginTop: 16, marginBottom: 0 }}>
          <div className="card">
            <p className="card-title">Điểm thô (Raw Score)</p>
            <p className="card-value">
              {raw} / {total}
            </p>
          </div>

          {session.module === 'toeic' && (
            <div className="card">
              <p className="card-title">Điểm ước tính (Estimated)</p>
              {session.estimatedScore ? (
                <>
                  <p className="card-value">{session.estimatedScore.total}</p>
                  <p className="card-sub">
                    L: {session.estimatedScore.listening} | R: {session.estimatedScore.reading} (Khác điểm thi thật)
                  </p>
                </>
              ) : (
                <p className="card-sub">
                  Chưa có bảng quy đổi hợp lệ — chỉ hiển thị Raw Score (L: {session.listeningRawScore ?? 0}, R: {session.readingRawScore ?? 0}).
                </p>
              )}
            </div>
          )}
        </div>
      </div>

      <div style={{ display: 'flex', flexDirection: 'column', gap: 12 }}>
        {session.questions.map((q) => {
          const snap = q.snapshot;
          return (
            <div key={q.id} className="card">
              <div style={{ display: 'flex', justifyContent: 'space-between', marginBottom: 8 }}>
                <strong>
                  Câu {q.questionIndex + 1}
                  {snap.isCritical ? ' (Câu điểm liệt)' : ''}
                </strong>
                <span
                  className="badge"
                  style={{
                    background: q.isCorrect ? 'var(--success-soft)' : 'var(--danger-soft)',
                    color: q.isCorrect ? 'var(--success)' : 'var(--danger)',
                  }}
                >
                  {q.isCorrect ? 'Đúng' : 'Sai'}
                </span>
              </div>
              <p style={{ margin: '0 0 10px' }}>{snap.questionText}</p>
              <div style={{ fontSize: 13, color: 'var(--text-secondary)' }}>
                Bạn chọn: <strong>{q.selectedKey ?? 'Chưa chọn'}</strong> • Đáp án đúng:{' '}
                <strong>{snap.correctKey}</strong>
              </div>
              {snap.explanation && (
                <p style={{ margin: '8px 0 0', fontSize: 13 }}>{snap.explanation}</p>
              )}
            </div>
          );
        })}
      </div>
    </div>
  );
};
