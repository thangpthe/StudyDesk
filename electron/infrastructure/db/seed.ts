import Database from 'better-sqlite3';

export function seedInitialData(db: Database.Database): void {
  const now = Date.now();
  const settings = {
    theme: 'light',
    dailyGoals: { toeicQuestions: 25 },
    autoBackup: { enabled: true, intervalHours: 24, keepCount: 7, lastBackupAt: null },
    reminders: { enabled: false, time: '20:00', lastNotifiedDate: null },
  };
  const insertSetting = db.prepare('INSERT OR IGNORE INTO app_settings (key, value_json, updated_at) VALUES (?, ?, ?)');
  for (const [key, value] of Object.entries(settings)) insertSetting.run(key, JSON.stringify(value), now);

  const insertRule = db.prepare(`
    INSERT OR IGNORE INTO exam_rules (id, module, name, version, is_active, config_json, created_at)
    VALUES (?, 'toeic', ?, '1.0.0', 1, ?, ?)
  `);
  insertRule.run(
    'rule-toeic-v1',
    'Quy chuẩn thi TOEIC Listening & Reading (200 câu / 120 phút)',
    JSON.stringify({
      listening: { totalQuestions: 100, durationSeconds: 45 * 60 },
      reading: { totalQuestions: 100, durationSeconds: 75 * 60 },
    }),
    now
  );
}
