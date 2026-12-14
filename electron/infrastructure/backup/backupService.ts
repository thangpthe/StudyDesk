import Database from 'better-sqlite3';
import crypto from 'node:crypto';
import fs from 'node:fs';
import path from 'node:path';
import { app } from 'electron';
import { closeDb, getDatabasePath, getDb } from '../db/connection';
import { runMigrations } from '../db/migrator';

export interface BackupEntry {
  id: string;
  filePath: string;
  backupType: 'auto' | 'manual';
  schemaVersion: string;
  createdAt: number;
  sizeBytes: number;
}

export interface BackupValidationResult {
  valid: boolean;
  schemaVersion: string | null;
  questionCount: number;
  examCount: number;
  error?: string;
}

export function getBackupsDir(): string {
  const dir = path.join(app.getPath('userData'), 'backups');
  if (!fs.existsSync(dir)) {
    fs.mkdirSync(dir, { recursive: true });
  }
  return dir;
}

export async function createBackup(
  db: Database.Database,
  backupType: 'auto' | 'manual',
  schemaVersion: string
): Promise<BackupEntry> {
  const dir = getBackupsDir();
  const stamp = new Date().toISOString().replace(/[:.]/g, '-');
  const fileName = `studydesk-${backupType}-${stamp}.db`;
  const destPath = path.join(dir, fileName);

  await db.backup(destPath);

  const stat = fs.statSync(destPath);
  const now = Date.now();
  const id = crypto.randomUUID();

  db.prepare(
    `INSERT INTO backup_history (id, file_path, backup_type, schema_version, created_at, size_bytes)
     VALUES (?, ?, ?, ?, ?, ?)`
  ).run(id, destPath, backupType, schemaVersion, now, stat.size);

  if (backupType === 'auto') {
    pruneOldAutoBackups(db, 7);
  }

  return {
    id,
    filePath: destPath,
    backupType,
    schemaVersion,
    createdAt: now,
    sizeBytes: stat.size,
  };
}

function pruneOldAutoBackups(db: Database.Database, keepCount: number): void {
  const rows = db
    .prepare(
      `SELECT id, file_path FROM backup_history
       WHERE backup_type = 'auto'
       ORDER BY created_at DESC`
    )
    .all() as Array<{ id: string; file_path: string }>;

  const toDelete = rows.slice(keepCount);
  for (const row of toDelete) {
    try {
      if (fs.existsSync(row.file_path)) {
        fs.unlinkSync(row.file_path);
      }
    } catch {
      // Bỏ qua nếu file đã bị xóa ngoài hệ thống
    }
    db.prepare('DELETE FROM backup_history WHERE id = ?').run(row.id);
  }
}

export async function runDailyAutoBackupIfDue(
  db: Database.Database,
  schemaVersion: string
): Promise<BackupEntry | null> {
  const row = db
    .prepare("SELECT value_json FROM app_settings WHERE key = 'autoBackup'")
    .get() as { value_json: string } | undefined;

  const cfg = row
    ? (JSON.parse(row.value_json) as {
        enabled?: boolean;
        intervalHours?: number;
        keepCount?: number;
        lastBackupAt?: number | null;
      })
    : { enabled: true, intervalHours: 24, keepCount: 7, lastBackupAt: null };

  if (cfg.enabled === false) {
    return null;
  }

  const intervalMs = (cfg.intervalHours ?? 24) * 60 * 60 * 1000;
  const now = Date.now();
  if (cfg.lastBackupAt && now - cfg.lastBackupAt < intervalMs) {
    return null;
  }

  const entry = await createBackup(db, 'auto', schemaVersion);
  db.prepare(
    `INSERT INTO app_settings (key, value_json, updated_at)
     VALUES ('autoBackup', ?, ?)
     ON CONFLICT(key) DO UPDATE SET value_json = excluded.value_json, updated_at = excluded.updated_at`
  ).run(JSON.stringify({ ...cfg, lastBackupAt: now }), now);

  return entry;
}

export function listBackups(db: Database.Database): BackupEntry[] {
  return db
    .prepare(
      `SELECT id, file_path as filePath, backup_type as backupType,
              schema_version as schemaVersion, created_at as createdAt, size_bytes as sizeBytes
       FROM backup_history
       ORDER BY created_at DESC`
    )
    .all() as BackupEntry[];
}

export function validateBackupFile(filePath: string): BackupValidationResult {
  if (!fs.existsSync(filePath)) {
    return {
      valid: false,
      schemaVersion: null,
      questionCount: 0,
      examCount: 0,
      error: 'Không tìm thấy tệp sao lưu.',
    };
  }

  let testDb: Database.Database | null = null;
  try {
    testDb = new Database(filePath, { readonly: true });
    const integrity = testDb.pragma('integrity_check', { simple: true }) as string;
    if (integrity !== 'ok') {
      return {
        valid: false,
        schemaVersion: null,
        questionCount: 0,
        examCount: 0,
        error: `Tệp sao lưu bị lỗi toàn vẹn (${integrity}).`,
      };
    }

    const tables = testDb
      .prepare("SELECT name FROM sqlite_master WHERE type='table'")
      .all() as Array<{ name: string }>;
    const tableSet = new Set(tables.map((t) => t.name));
    for (const req of ['schema_migrations', 'datasets', 'questions', 'exam_sessions']) {
      if (!tableSet.has(req)) {
        return {
          valid: false,
          schemaVersion: null,
          questionCount: 0,
          examCount: 0,
          error: `Tệp sao lưu thiếu bảng dữ liệu bắt buộc (${req}).`,
        };
      }
    }

    const latestMig = testDb
      .prepare('SELECT version FROM schema_migrations ORDER BY applied_at DESC LIMIT 1')
      .get() as { version: string } | undefined;
    const qCount = (testDb.prepare('SELECT COUNT(*) as c FROM questions').get() as { c: number }).c;
    const eCount = (testDb.prepare('SELECT COUNT(*) as c FROM exam_sessions').get() as { c: number }).c;

    return {
      valid: true,
      schemaVersion: latestMig?.version ?? null,
      questionCount: qCount,
      examCount: eCount,
    };
  } catch (err) {
    return {
      valid: false,
      schemaVersion: null,
      questionCount: 0,
      examCount: 0,
      error: err instanceof Error ? err.message : 'Không thể đọc tệp sao lưu.',
    };
  } finally {
    testDb?.close();
  }
}

export function restoreBackupFile(filePath: string): { schemaVersion: string } {
  const check = validateBackupFile(filePath);
  if (!check.valid) {
    throw new Error(check.error || 'Tệp sao lưu không hợp lệ.');
  }

  const targetPath = getDatabasePath();
  closeDb();
  fs.copyFileSync(filePath, targetPath);

  const reopened = getDb();
  const schemaVersion = runMigrations(reopened);
  return { schemaVersion };
}
