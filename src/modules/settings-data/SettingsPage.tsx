import React, { useEffect, useState } from 'react';
import { BackupEntry, BackupValidationResult, ThemeMode } from '@/shared/types/app';
import { DataManagerPanel } from './DataManagerPanel';

type SettingsTab = 'general' | 'data' | 'backup' | 'about';

interface SettingsPageProps {
  theme: ThemeMode;
  onToggleTheme: () => void;
}

export const SettingsPage: React.FC<SettingsPageProps> = ({ theme, onToggleTheme }) => {
  const [tab, setTab] = useState<SettingsTab>('general');
  const [toeicGoal, setToeicGoal] = useState(25);
  const [reminderEnabled, setReminderEnabled] = useState(false);
  const [reminderTime, setReminderTime] = useState('20:00');
  const [autoBackupEnabled, setAutoBackupEnabled] = useState(true);
  const [backups, setBackups] = useState<BackupEntry[]>([]);
  const [appInfo, setAppInfo] = useState<{
    version: string;
    schemaVersion: string;
    dbPath: string;
    platform: string;
  } | null>(null);
  const [pendingRestore, setPendingRestore] = useState<{
    filePath: string;
    validation: BackupValidationResult;
  } | null>(null);
  const [feedback, setFeedback] = useState<{ type: 'success' | 'danger'; text: string } | null>(
    null
  );

  const loadBackups = () => {
    window.studyDesk?.backup.list().then(setBackups).catch(console.error);
  };

  useEffect(() => {
    if (!window.studyDesk) return;
    window.studyDesk.settings
      .getAll()
      .then((s) => {
        if (s.dailyGoals && typeof s.dailyGoals === 'object') {
          const g = s.dailyGoals as { toeicQuestions?: number };
          setToeicGoal(g.toeicQuestions ?? 25);
        }
        if (s.reminders && typeof s.reminders === 'object') {
          const r = s.reminders as { enabled?: boolean; time?: string };
          setReminderEnabled(Boolean(r.enabled));
          setReminderTime(r.time ?? '20:00');
        }
        if (s.autoBackup && typeof s.autoBackup === 'object') {
          const b = s.autoBackup as { enabled?: boolean };
          setAutoBackupEnabled(b.enabled !== false);
        }
      })
      .catch(console.error);

    loadBackups();
    window.studyDesk.app.getInfo().then(setAppInfo).catch(console.error);
  }, []);

  const handleSaveGeneral = async () => {
    if (!window.studyDesk) return;
    setFeedback(null);
    await window.studyDesk.settings.update('dailyGoals', {
      toeicQuestions: toeicGoal,
    });
    await window.studyDesk.settings.update('reminders', {
      enabled: reminderEnabled,
      time: reminderTime,
      lastNotifiedDate: null,
    });
    setFeedback({ type: 'success', text: 'Đã lưu cài đặt mục tiêu và nhắc nhở học tập.' });
  };

  const handleTestNotification = async () => {
    if (!window.studyDesk) return;
    const ok = await window.studyDesk.settings.testNotification();
    setFeedback(
      ok
        ? { type: 'success', text: 'Đã gửi thông báo nhắc nhở Windows.' }
        : { type: 'danger', text: 'Hệ thống hiện không hỗ trợ thông báo desktop.' }
    );
  };

  const handleToggleAutoBackup = async (enabled: boolean) => {
    setAutoBackupEnabled(enabled);
    if (!window.studyDesk) return;
    const all = await window.studyDesk.settings.getAll();
    const prev =
      all.autoBackup && typeof all.autoBackup === 'object' ? all.autoBackup : {};
    await window.studyDesk.settings.update('autoBackup', {
      ...prev,
      enabled,
      intervalHours: 24,
      keepCount: 7,
    });
  };

  const handleCreateBackup = async () => {
    if (!window.studyDesk) return;
    setFeedback(null);
    try {
      await window.studyDesk.backup.create();
      loadBackups();
      setFeedback({ type: 'success', text: 'Đã tạo bản sao lưu thủ công thành công.' });
    } catch (err) {
      setFeedback({
        type: 'danger',
        text: err instanceof Error ? err.message : 'Lỗi khi tạo bản sao lưu.',
      });
    }
  };

  const handlePickRestore = async () => {
    if (!window.studyDesk) return;
    setFeedback(null);
    const picked = await window.studyDesk.backup.pickAndValidate();
    if (picked) {
      setPendingRestore(picked);
    }
  };

  const handleConfirmRestore = async () => {
    if (!window.studyDesk || !pendingRestore) return;
    try {
      await window.studyDesk.backup.restore(pendingRestore.filePath);
      setPendingRestore(null);
      loadBackups();
      setFeedback({
        type: 'success',
        text: 'Đã khôi phục dữ liệu thành công từ bản sao lưu.',
      });
    } catch (err) {
      setFeedback({
        type: 'danger',
        text: err instanceof Error ? err.message : 'Không thể khôi phục bản sao lưu.',
      });
    }
  };

  return (
    <div>
      <div className="page-header">
        <h2>Cài đặt &amp; Dữ liệu</h2>
        <p>Quản lý bộ dữ liệu, sao lưu/khôi phục, nhắc nhở học tập và thông tin ứng dụng</p>
      </div>

      <div className="tabs">
        <button
          type="button"
          className={`tab-btn ${tab === 'general' ? 'active' : ''}`}
          onClick={() => setTab('general')}
        >
          Chung &amp; Nhắc nhở
        </button>
        <button
          type="button"
          className={`tab-btn ${tab === 'data' ? 'active' : ''}`}
          onClick={() => setTab('data')}
        >
          Quản lý Dữ liệu
        </button>
        <button
          type="button"
          className={`tab-btn ${tab === 'backup' ? 'active' : ''}`}
          onClick={() => setTab('backup')}
        >
          Sao lưu &amp; Khôi phục
        </button>
        <button
          type="button"
          className={`tab-btn ${tab === 'about' ? 'active' : ''}`}
          onClick={() => setTab('about')}
        >
          Thông tin ứng dụng
        </button>
      </div>

      {feedback && <div className={`alert-box ${feedback.type}`}>{feedback.text}</div>}

      {tab === 'general' && (
        <div style={{ display: 'flex', flexDirection: 'column', gap: 16 }}>
          <div className="card">
            <h3 style={{ marginTop: 0 }}>Giao diện</h3>
            <button type="button" className="btn" onClick={onToggleTheme}>
              Chuyển giao diện (Hiện tại: {theme === 'light' ? 'Sáng' : 'Tối'})
            </button>
          </div>

          <div className="card">
            <h3 style={{ marginTop: 0 }}>Mục tiêu hằng ngày &amp; Nhắc nhở Windows</h3>
            <div className="card-grid" style={{ marginBottom: 12 }}>
              <div className="form-field">
                <label>Mục tiêu câu hỏi TOEIC / ngày</label>
                <input
                  type="number"
                  min={1}
                  value={toeicGoal}
                  onChange={(e) => setToeicGoal(Number(e.target.value))}
                />
              </div>
            </div>

            <label style={{ display: 'flex', alignItems: 'center', gap: 8, marginBottom: 12, cursor: 'pointer' }}>
              <input
                type="checkbox"
                checked={reminderEnabled}
                onChange={(e) => setReminderEnabled(e.target.checked)}
              />
              <span>Bật nhắc nhở học tập qua Windows Notification</span>
            </label>

            <div className="form-field" style={{ maxWidth: 180 }}>
              <label>Giờ nhắc nhở hằng ngày</label>
              <input
                type="time"
                value={reminderTime}
                onChange={(e) => setReminderTime(e.target.value)}
              />
            </div>

            <div style={{ display: 'flex', gap: 8 }}>
              <button type="button" className="btn btn-primary" onClick={handleSaveGeneral}>
                Lưu cài đặt
              </button>
              <button type="button" className="btn" onClick={handleTestNotification}>
                Gửi thông báo thử
              </button>
            </div>
          </div>
        </div>
      )}

      {tab === 'data' && <DataManagerPanel />}

      {tab === 'backup' && (
        <div style={{ display: 'flex', flexDirection: 'column', gap: 16 }}>
          <div className="card">
            <h3 style={{ marginTop: 0 }}>Sao lưu &amp; Khôi phục dữ liệu</h3>
            <p style={{ color: 'var(--text-secondary)', fontSize: 13 }}>
              Sao lưu tự động chạy mỗi ngày khi mở ứng dụng và lưu giữ tối đa 7 bản gần nhất.
            </p>

            <label style={{ display: 'flex', alignItems: 'center', gap: 8, marginBottom: 14, cursor: 'pointer' }}>
              <input
                type="checkbox"
                checked={autoBackupEnabled}
                onChange={(e) => handleToggleAutoBackup(e.target.checked)}
              />
              <span>Bật sao lưu tự động hằng ngày</span>
            </label>

            <div style={{ display: 'flex', gap: 8 }}>
              <button type="button" className="btn btn-primary" onClick={handleCreateBackup}>
                Sao lưu ngay
              </button>
              <button type="button" className="btn" onClick={handlePickRestore}>
                Chọn tệp để Khôi phục...
              </button>
            </div>
          </div>

          <div className="card">
            <h3 style={{ marginTop: 0 }}>Lịch sử bản sao lưu</h3>
            {backups.length === 0 ? (
              <p style={{ margin: 0, color: 'var(--text-secondary)' }}>Chưa có bản sao lưu nào.</p>
            ) : (
              <div style={{ display: 'flex', flexDirection: 'column', gap: 8 }}>
                {backups.map((b) => (
                  <div
                    key={b.id}
                    style={{
                      display: 'flex',
                      justifyContent: 'space-between',
                      alignItems: 'center',
                      padding: '8px 10px',
                      border: '1px solid var(--border-color)',
                      borderRadius: 6,
                      fontSize: 13,
                    }}
                  >
                    <div>
                      <strong>{b.backupType === 'auto' ? 'Tự động' : 'Thủ công'}</strong> •{' '}
                      {new Date(b.createdAt).toLocaleString('vi-VN')} •{' '}
                      {Math.round(b.sizeBytes / 1024)} KB
                      <div style={{ fontSize: 11, color: 'var(--text-muted)' }}>{b.filePath}</div>
                    </div>
                  </div>
                ))}
              </div>
            )}
          </div>
        </div>
      )}

      {tab === 'about' && (
        <div className="card">
          <h3 style={{ marginTop: 0 }}>Thông tin StudyDesk</h3>
          <p><strong>Phiên bản ứng dụng:</strong> {appInfo?.version ?? '0.1.0'}</p>
          <p><strong>Phiên bản Schema CSDL:</strong> {appInfo?.schemaVersion ?? '—'}</p>
          <p><strong>Nền tảng:</strong> {appInfo?.platform ?? 'win32'}</p>
          <p style={{ marginBottom: 0 }}>
            <strong>Đường dẫn CSDL cục bộ:</strong>{' '}
            <code style={{ fontSize: 12 }}>{appInfo?.dbPath ?? '—'}</code>
          </p>
        </div>
      )}

      {pendingRestore && (
        <div className="modal-backdrop">
          <div className="modal-card">
            <h3 style={{ marginTop: 0 }}>Xác nhận khôi phục dữ liệu</h3>
            {pendingRestore.validation.valid ? (
              <>
                <div className="alert-box warning">
                  <strong>Cảnh báo:</strong> Khôi phục sẽ thay thế toàn bộ dữ liệu hiện tại bằng nội dung trong tệp sao lưu đã chọn. Hành động này không thể hoàn tác.
                </div>
                <p style={{ fontSize: 13 }}>
                  • Schema: {pendingRestore.validation.schemaVersion ?? 'N/A'}
                  <br />• Số câu hỏi: {pendingRestore.validation.questionCount}
                  <br />• Số bài thi đã lưu: {pendingRestore.validation.examCount}
                </p>
              </>
            ) : (
              <div className="alert-box danger">
                Tệp sao lưu không hợp lệ: {pendingRestore.validation.error}
              </div>
            )}

            <div style={{ display: 'flex', justifyContent: 'flex-end', gap: 8 }}>
              <button type="button" className="btn" onClick={() => setPendingRestore(null)}>
                Hủy
              </button>
              {pendingRestore.validation.valid && (
                <button type="button" className="btn btn-primary" onClick={handleConfirmRestore}>
                  Xác nhận Khôi phục
                </button>
              )}
            </div>
          </div>
        </div>
      )}
    </div>
  );
};
