import { Notification } from 'electron';
import Database from 'better-sqlite3';

export function showStudyReminderNotification(
  db: Database.Database,
  customBody?: string
): boolean {
  if (!Notification.isSupported()) {
    return false;
  }

  const mistakeCount = (
    db
      .prepare("SELECT COUNT(*) as c FROM mistake_book WHERE review_status != 'resolved'")
      .get() as { c: number }
  ).c;

  const goalsRow = db
    .prepare("SELECT value_json FROM app_settings WHERE key = 'dailyGoals'")
    .get() as { value_json: string } | undefined;
  const goals = goalsRow
    ? (JSON.parse(goalsRow.value_json) as { toeicQuestions?: number })
    : { toeicQuestions: 25 };

  const body =
    customBody ??
    `Mục tiêu hôm nay: ${goals.toeicQuestions ?? 25} câu TOEIC. Hiện có ${mistakeCount} câu trong Sổ tay lỗi sai cần ôn tập.`;

  const notif = new Notification({
    title: 'StudyDesk — Nhắc nhở học tập',
    body,
  });
  notif.show();
  return true;
}

export function startReminderScheduler(getDb: () => Database.Database): NodeJS.Timeout {
  return setInterval(() => {
    try {
      const db = getDb();
      const row = db
        .prepare("SELECT value_json FROM app_settings WHERE key = 'reminders'")
        .get() as { value_json: string } | undefined;
      if (!row) return;

      const cfg = JSON.parse(row.value_json) as {
        enabled?: boolean;
        time?: string;
        lastNotifiedDate?: string | null;
      };
      if (!cfg.enabled || !cfg.time) return;

      const now = new Date();
      const today = now.toISOString().slice(0, 10);
      if (cfg.lastNotifiedDate === today) return;

      const hhmm = `${String(now.getHours()).padStart(2, '0')}:${String(now.getMinutes()).padStart(2, '0')}`;
      if (hhmm === cfg.time) {
        const sent = showStudyReminderNotification(db);
        if (sent) {
          db.prepare(
            `UPDATE app_settings SET value_json = ?, updated_at = ? WHERE key = 'reminders'`
          ).run(JSON.stringify({ ...cfg, lastNotifiedDate: today }), Date.now());
        }
      }
    } catch {
      // Bỏ qua lỗi định kỳ không nghiêm trọng
    }
  }, 60_000);
}
