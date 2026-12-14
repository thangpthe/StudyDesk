import React, { useEffect, useState } from 'react';
import {
  DashboardSummary,
  ExamSessionView,
  NavPageId,
  ProgressStats,
} from '@/shared/types/app';

interface DashboardPageProps {
  onNavigate: (page: NavPageId) => void;
  onReviewExam: (session: ExamSessionView) => void;
}

export const DashboardPage: React.FC<DashboardPageProps> = ({
  onNavigate,
  onReviewExam,
}) => {
  const [summary, setSummary] = useState<DashboardSummary | null>(null);
  const [stats, setStats] = useState<ProgressStats | null>(null);
  const [dailyGoals, setDailyGoals] = useState<{ toeicQuestions: number }>({ toeicQuestions: 25 });
  const [reminderEnabled, setReminderEnabled] = useState(false);

  useEffect(() => {
    if (!window.studyDesk) return;
    window.studyDesk.dashboard.getSummary().then(setSummary).catch(console.error);
    window.studyDesk.progress.getStats(30).then(setStats).catch(console.error);
    window.studyDesk.settings
      .getAll()
      .then((s) => {
        if (s.dailyGoals && typeof s.dailyGoals === 'object') {
          const g = s.dailyGoals as { toeicQuestions?: number };
          setDailyGoals({ toeicQuestions: g.toeicQuestions ?? 25 });
        }
        if (s.reminders && typeof s.reminders === 'object') {
          setReminderEnabled(Boolean((s.reminders as { enabled?: boolean }).enabled));
        }
      })
      .catch(console.error);
  }, []);

  const weakTopics =
    stats?.topicStats
      .filter((t) => t.totalAttempts > 0 && t.accuracyPercent < 70)
      .sort((a, b) => a.accuracyPercent - b.accuracyPercent)
      .slice(0, 4) ?? [];

  const openExam = async (id: string) => {
    if (!window.studyDesk) return;
    const detail = await window.studyDesk.exam.getDetail(id);
    if (detail) onReviewExam(detail);
  };

  return (
    <div>
      <div className="page-header">
        <h2>Tổng quan học tập</h2>
        <p>Theo dõi tiến độ ôn thi TOEIC Listening &amp; Reading (Mục tiêu 600–750)</p>
      </div>

      <div className="card-grid">
        <div className="card">
          <p className="card-title">TOEIC</p>
          <p className="card-value">
            {summary ? `${summary.toeicPracticedCount} / ${summary.toeicQuestionsTotal}` : '—'}
          </p>
          <p className="card-sub">Mục tiêu ngày: {dailyGoals.toeicQuestions} câu</p>
        </div>

        <div className="card">
          <p className="card-title">TOEIC Listening &amp; Reading</p>
          <p className="card-value">
            {summary ? `${summary.toeicPracticedCount} / ${summary.toeicQuestionsTotal}` : '—'}
          </p>
          <p className="card-sub">Mục tiêu ngày: {dailyGoals.toeicQuestions} câu</p>
        </div>

        <div className="card">
          <p className="card-title">Sổ tay lỗi sai</p>
          <p className="card-value">{summary ? summary.mistakeUnreviewedCount : '—'}</p>
          <p className="card-sub">Câu hỏi cần ôn tập lại</p>
        </div>

        <div className="card">
          <p className="card-title">Nhắc nhở học tập</p>
          <p className="card-value" style={{ fontSize: 18 }}>
            {reminderEnabled ? 'Đang bật' : 'Đang tắt'}
          </p>
          <p className="card-sub">Thông báo Windows định kỳ</p>
        </div>
      </div>

      <div className="card-grid">
        <div className="card">
          <h3 style={{ marginTop: 0 }}>Chủ đề / Kỹ năng cần cải thiện</h3>
          {weakTopics.length === 0 ? (
            <p style={{ margin: 0, color: 'var(--text-secondary)' }}>
              Chưa phát hiện điểm yếu (&lt; 70% chính xác). Hãy tiếp tục luyện tập!
            </p>
          ) : (
            <div style={{ display: 'flex', flexDirection: 'column', gap: 8 }}>
              {weakTopics.map((t) => (
                <div
                  key={`${t.module}-${t.topicOrPart}`}
                  style={{ display: 'flex', justifyContent: 'space-between', fontSize: 13 }}
                >
                  <span>
                    <strong>{t.module.toUpperCase()}</strong> — {t.topicOrPart}
                  </span>
                  <span style={{ color: 'var(--danger)', fontWeight: 600 }}>
                    {t.accuracyPercent}% ({t.correctAttempts}/{t.totalAttempts})
                  </span>
                </div>
              ))}
            </div>
          )}
        </div>

        <div className="card">
          <h3 style={{ marginTop: 0 }}>Kết quả thi thử gần đây</h3>
          {!summary || summary.recentExams.length === 0 ? (
            <p style={{ margin: 0, color: 'var(--text-secondary)' }}>
              Chưa có bài thi thử nào hoàn thành.
            </p>
          ) : (
            <div style={{ display: 'flex', flexDirection: 'column', gap: 8 }}>
              {summary.recentExams.map((ex) => (
                <div
                  key={ex.id}
                  style={{
                    display: 'flex',
                    justifyContent: 'space-between',
                    alignItems: 'center',
                    fontSize: 13,
                  }}
                >
                  <span>
                    <strong>TOEIC</strong> (
                    {ex.mode === 'official' ? 'Chuẩn' : 'Tự chọn'}) • Raw: {ex.rawScore ?? 0}
                    {ex.passed !== null ? (ex.passed ? ' • ĐẠT' : ' • KHÔNG ĐẠT') : ''}
                  </span>
                  <button type="button" className="btn" onClick={() => openExam(ex.id)}>
                    Xem
                  </button>
                </div>
              ))}
            </div>
          )}
        </div>
      </div>

      <div className="card">
        <h3 style={{ marginTop: 0 }}>Bắt đầu nhanh</h3>
        <div style={{ display: 'flex', gap: 10, flexWrap: 'wrap' }}>
          <button
            type="button"
            className="btn btn-primary"
            onClick={() => onNavigate('toeic')}
          >
            Luyện thi TOEIC L&amp;R
          </button>
          <button type="button" className="btn" onClick={() => onNavigate('history')}>
            Mở Sổ tay lỗi sai &amp; Tiến độ
          </button>
        </div>
      </div>
    </div>
  );
};
