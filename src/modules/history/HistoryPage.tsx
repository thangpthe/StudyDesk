import React, { useEffect, useState } from 'react';
import {
  ExamHistoryItem,
  ExamSessionView,
  MistakeEntry,
  ModuleType,
  ProgressStats,
  ReviewStatus,
} from '@/shared/types/app';

type HistoryTab = 'progress' | 'exams' | 'mistakes';

interface HistoryPageProps {
  onReviewExam: (session: ExamSessionView) => void;
}

export const HistoryPage: React.FC<HistoryPageProps> = ({ onReviewExam }) => {
  const [tab, setTab] = useState<HistoryTab>('progress');
  const [daysRange, setDaysRange] = useState<number>(30);
  const [stats, setStats] = useState<ProgressStats | null>(null);
  const [exams, setExams] = useState<ExamHistoryItem[]>([]);
  const [examFilter, setExamFilter] = useState<'' | ModuleType>('');

  const [mistakes, setMistakes] = useState<MistakeEntry[]>([]);
  const [mistakeModule, setMistakeModule] = useState<'' | ModuleType>('');
  const [mistakeStatus, setMistakeStatus] = useState<'' | ReviewStatus>('');
  const [mistakeSort, setMistakeSort] = useState<'recent' | 'frequency'>('recent');
  const [selectedIds, setSelectedIds] = useState<string[]>([]);

  useEffect(() => {
    if (!window.studyDesk) return;
    window.studyDesk.progress.getStats(daysRange).then(setStats).catch(console.error);
  }, [daysRange]);

  useEffect(() => {
    if (!window.studyDesk) return;
    window.studyDesk.exam
      .getHistory(examFilter || undefined)
      .then(setExams)
      .catch(console.error);
  }, [examFilter]);

  const loadMistakes = () => {
    if (!window.studyDesk) return;
    window.studyDesk.mistakes
      .list({
        module: mistakeModule || undefined,
        reviewStatus: mistakeStatus || undefined,
        sortBy: mistakeSort,
      })
      .then((list) => {
        setMistakes(list);
        setSelectedIds([]);
      })
      .catch(console.error);
  };

  useEffect(() => {
    loadMistakes();
  }, [mistakeModule, mistakeStatus, mistakeSort]);

  const handleBulkStatus = async (status: ReviewStatus) => {
    if (!window.studyDesk || selectedIds.length === 0) return;
    await window.studyDesk.mistakes.updateStatus(selectedIds, status);
    loadMistakes();
  };

  const handleSingleStatus = async (id: string, status: ReviewStatus) => {
    if (!window.studyDesk) return;
    await window.studyDesk.mistakes.updateStatus([id], status);
    loadMistakes();
  };

  const toggleSelect = (id: string) => {
    setSelectedIds((prev) =>
      prev.includes(id) ? prev.filter((x) => x !== id) : [...prev, id]
    );
  };

  const openExamDetail = async (id: string) => {
    if (!window.studyDesk) return;
    const detail = await window.studyDesk.exam.getDetail(id);
    if (detail) onReviewExam(detail);
  };

  const maxDailyTotal = Math.max(1, ...(stats?.daily.map((d) => d.total) ?? [1]));

  return (
    <div>
      <div className="page-header">
        <h2>Lịch sử &amp; Tiến độ</h2>
        <p>Thống kê luyện tập, lịch sử bài thi bất biến và Sổ tay lỗi sai dùng chung</p>
      </div>

      <div className="tabs">
        <button
          type="button"
          className={`tab-btn ${tab === 'progress' ? 'active' : ''}`}
          onClick={() => setTab('progress')}
        >
          Biểu đồ &amp; Thống kê
        </button>
        <button
          type="button"
          className={`tab-btn ${tab === 'exams' ? 'active' : ''}`}
          onClick={() => setTab('exams')}
        >
          Lịch sử bài thi
        </button>
        <button
          type="button"
          className={`tab-btn ${tab === 'mistakes' ? 'active' : ''}`}
          onClick={() => setTab('mistakes')}
        >
          Sổ tay lỗi sai ({mistakes.length})
        </button>
      </div>

      {tab === 'progress' && (
        <div style={{ display: 'flex', flexDirection: 'column', gap: 16 }}>
          <div className="card">
            <div style={{ display: 'flex', justifyContent: 'space-between', alignItems: 'center', marginBottom: 14 }}>
              <h3 style={{ margin: 0 }}>Biểu đồ luyện tập</h3>
              <div style={{ display: 'flex', gap: 6 }}>
                {[
                  { days: 1, label: 'Hôm nay' },
                  { days: 7, label: '7 ngày' },
                  { days: 30, label: '30 ngày' },
                ].map((opt) => (
                  <button
                    key={opt.days}
                    type="button"
                    className={`btn ${daysRange === opt.days ? 'btn-primary' : ''}`}
                    onClick={() => setDaysRange(opt.days)}
                  >
                    {opt.label}
                  </button>
                ))}
              </div>
            </div>

            {!stats || stats.daily.length === 0 ? (
              <p style={{ margin: 0, color: 'var(--text-secondary)' }}>
                Chưa có dữ liệu luyện tập trong khoảng thời gian này.
              </p>
            ) : (
              <div style={{ display: 'flex', alignItems: 'flex-end', gap: 10, height: 160, paddingTop: 12 }}>
                {stats.daily.map((d) => {
                  const heightPct = Math.round((d.total / maxDailyTotal) * 100);
                  const correctPct = d.total > 0 ? Math.round((d.correct / d.total) * 100) : 0;
                  return (
                    <div
                      key={d.date}
                      style={{
                        flex: 1,
                        minWidth: 24,
                        maxWidth: 52,
                        display: 'flex',
                        flexDirection: 'column',
                        alignItems: 'center',
                        gap: 4,
                      }}
                      title={`${d.date}: ${d.correct}/${d.total} đúng (${correctPct}%)`}
                    >
                      <span style={{ fontSize: 11, color: 'var(--text-muted)' }}>{d.total}</span>
                      <div
                        style={{
                          width: '100%',
                          height: `${Math.max(8, heightPct)}px`,
                          background: 'var(--accent)',
                          borderRadius: '4px 4px 0 0',
                        }}
                      />
                      <span style={{ fontSize: 10, color: 'var(--text-muted)' }}>
                        {d.date.slice(5)}
                      </span>
                    </div>
                  );
                })}
              </div>
            )}
          </div>

          <div className="card">
            <h3 style={{ marginTop: 0 }}>Hiệu suất theo chủ đề / Part</h3>
            {!stats || stats.topicStats.length === 0 ? (
              <p style={{ margin: 0, color: 'var(--text-secondary)' }}>
                Chưa có thống kê theo chủ đề.
              </p>
            ) : (
              <div style={{ display: 'flex', flexDirection: 'column', gap: 8 }}>
                {stats.topicStats.map((t) => (
                  <div
                    key={`${t.module}-${t.topicOrPart}`}
                    style={{
                      display: 'flex',
                      justifyContent: 'space-between',
                      padding: '8px 10px',
                      border: '1px solid var(--border-color)',
                      borderRadius: 6,
                    }}
                  >
                    <span>
                      <strong>{t.module.toUpperCase()}</strong> — {t.topicOrPart}
                    </span>
                    <span>
                      {t.correctAttempts}/{t.totalAttempts} đúng (<strong>{t.accuracyPercent}%</strong>)
                    </span>
                  </div>
                ))}
              </div>
            )}
          </div>
        </div>
      )}

      {tab === 'exams' && (
        <div className="card">
          <div style={{ marginBottom: 14 }}>
            <select
              value={examFilter}
              onChange={(e) => setExamFilter(e.target.value as '' | ModuleType)}
              style={{
                padding: '7px 10px',
                borderRadius: 6,
                border: '1px solid var(--border-color)',
                background: 'var(--bg-surface)',
                color: 'var(--text-primary)',
              }}
            >
              <option value="">Tất cả phân hệ</option>
              <option value="toeic">TOEIC L&amp;R</option>
            </select>
          </div>

          {exams.length === 0 ? (
            <p style={{ margin: 0, color: 'var(--text-secondary)' }}>
              Chưa có bài thi nào được lưu.
            </p>
          ) : (
            <div style={{ display: 'flex', flexDirection: 'column', gap: 10 }}>
              {exams.map((ex) => (
                <div
                  key={ex.id}
                  style={{
                    display: 'flex',
                    justifyContent: 'space-between',
                    alignItems: 'center',
                    padding: '10px 12px',
                    border: '1px solid var(--border-color)',
                    borderRadius: 6,
                  }}
                >
                  <div>
                    <strong>
                      TOEIC L&R —{' '}
                      {ex.mode === 'official' ? 'Chuẩn' : 'Tự chọn'}
                    </strong>
                    <span style={{ marginLeft: 10, fontSize: 13, color: 'var(--text-secondary)' }}>
                      Raw: {ex.rawScore}/{ex.totalQuestions}
                      {ex.passed !== null ? (ex.passed ? ' • ĐẠT' : ' • KHÔNG ĐẠT') : ''}
                    </span>
                    <div style={{ fontSize: 12, color: 'var(--text-muted)' }}>
                      {new Date(ex.completedAt).toLocaleString('vi-VN')} • Dataset v{ex.datasetVersion}
                    </div>
                  </div>
                  <button type="button" className="btn" onClick={() => openExamDetail(ex.id)}>
                    Xem lại
                  </button>
                </div>
              ))}
            </div>
          )}
        </div>
      )}

      {tab === 'mistakes' && (
        <div>
          <div
            className="card"
            style={{
              marginBottom: 16,
              display: 'flex',
              flexWrap: 'wrap',
              gap: 10,
              alignItems: 'center',
              justifyContent: 'space-between',
            }}
          >
            <div style={{ display: 'flex', gap: 8, flexWrap: 'wrap' }}>
              <select
                value={mistakeModule}
                onChange={(e) => setMistakeModule(e.target.value as '' | ModuleType)}
                style={{
                  padding: '7px 10px',
                  borderRadius: 6,
                  border: '1px solid var(--border-color)',
                  background: 'var(--bg-surface)',
                  color: 'var(--text-primary)',
                }}
              >
                <option value="">Tất cả phân hệ</option>
                <option value="toeic">TOEIC L&amp;R</option>
              </select>

              <select
                value={mistakeStatus}
                onChange={(e) => setMistakeStatus(e.target.value as '' | ReviewStatus)}
                style={{
                  padding: '7px 10px',
                  borderRadius: 6,
                  border: '1px solid var(--border-color)',
                  background: 'var(--bg-surface)',
                  color: 'var(--text-primary)',
                }}
              >
                <option value="">Tất cả trạng thái</option>
                <option value="unreviewed">Chưa ôn</option>
                <option value="reviewing">Đang ôn</option>
                <option value="resolved">Đã nắm vững</option>
              </select>

              <select
                value={mistakeSort}
                onChange={(e) => setMistakeSort(e.target.value as 'recent' | 'frequency')}
                style={{
                  padding: '7px 10px',
                  borderRadius: 6,
                  border: '1px solid var(--border-color)',
                  background: 'var(--bg-surface)',
                  color: 'var(--text-primary)',
                }}
              >
                <option value="recent">Mới sai gần đây</option>
                <option value="frequency">Sai nhiều lần nhất</option>
              </select>
            </div>

            {selectedIds.length > 0 && (
              <div style={{ display: 'flex', gap: 6 }}>
                <button
                  type="button"
                  className="btn"
                  onClick={() => handleBulkStatus('reviewing')}
                >
                  Đánh dấu Đang ôn ({selectedIds.length})
                </button>
                <button
                  type="button"
                  className="btn btn-primary"
                  onClick={() => handleBulkStatus('resolved')}
                >
                  Đánh dấu Đã nắm vững ({selectedIds.length})
                </button>
              </div>
            )}
          </div>

          <div style={{ display: 'flex', flexDirection: 'column', gap: 10 }}>
            {mistakes.length === 0 ? (
              <div className="card">
                <p style={{ margin: 0, color: 'var(--text-secondary)' }}>
                  Không có câu hỏi nào trong Sổ tay lỗi sai theo bộ lọc hiện tại.
                </p>
              </div>
            ) : (
              mistakes.map((m) => (
                <div key={m.id} className="card">
                  <div style={{ display: 'flex', justifyContent: 'space-between', alignItems: 'center', marginBottom: 8 }}>
                    <label style={{ display: 'flex', alignItems: 'center', gap: 8, cursor: 'pointer' }}>
                      <input
                        type="checkbox"
                        checked={selectedIds.includes(m.id)}
                        onChange={() => toggleSelect(m.id)}
                      />
                      <span className="badge">
                        {m.module.toUpperCase()} • {m.topicOrPart}
                      </span>
                      <span style={{ fontSize: 12, color: 'var(--danger)', fontWeight: 600 }}>
                        Sai {m.errorCount} lần
                      </span>
                    </label>

                    <select
                      value={m.reviewStatus}
                      onChange={(e) => handleSingleStatus(m.id, e.target.value as ReviewStatus)}
                      style={{
                        padding: '4px 8px',
                        borderRadius: 6,
                        border: '1px solid var(--border-color)',
                        background: 'var(--bg-surface)',
                        color: 'var(--text-primary)',
                        fontSize: 12,
                      }}
                    >
                      <option value="unreviewed">Chưa ôn</option>
                      <option value="reviewing">Đang ôn</option>
                      <option value="resolved">Đã nắm vững</option>
                    </select>
                  </div>

                  <p style={{ margin: '6px 0', fontWeight: 600 }}>{m.questionText}</p>
                  <p style={{ margin: 0, fontSize: 13, color: 'var(--text-secondary)' }}>
                    Đáp án đúng: <strong>{m.correctKey}</strong>
                    {m.explanation ? ` — ${m.explanation}` : ''}
                  </p>
                </div>
              ))
            )}
          </div>
        </div>
      )}
    </div>
  );
};
