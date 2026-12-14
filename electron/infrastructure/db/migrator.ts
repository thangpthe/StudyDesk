import Database from 'better-sqlite3';
import fs from 'node:fs';
import path from 'node:path';
import { app } from 'electron';

function resolveMigrationsDir(): string {
  const appPath = app.getAppPath();
  const candidates = [
    path.join(appPath, 'electron', 'infrastructure', 'db', 'migrations'),
    path.join(__dirname, 'migrations'),
  ];
  for (const dir of candidates) {
    if (fs.existsSync(dir)) {
      return dir;
    }
  }
  throw new Error('Không tìm thấy thư mục SQL migrations.');
}

export function runMigrations(db: Database.Database): string {
  const migrationsDir = resolveMigrationsDir();
  const files = fs
    .readdirSync(migrationsDir)
    .filter((f) => f.endsWith('.sql'))
    .sort();

  db.exec(`
    CREATE TABLE IF NOT EXISTS schema_migrations (
      version TEXT PRIMARY KEY,
      applied_at INTEGER NOT NULL
    );
  `);

  const appliedRows = db
    .prepare('SELECT version FROM schema_migrations')
    .all() as Array<{ version: string }>;
  const applied = new Set(appliedRows.map((r) => r.version));

  let latestVersion = '';
  for (const file of files) {
    const version = file.replace(/\.sql$/, '');
    latestVersion = version;
    if (applied.has(version)) {
      continue;
    }
    const sql = fs.readFileSync(path.join(migrationsDir, file), 'utf-8');
    const applyMigration = db.transaction(() => {
      db.exec(sql);
      db.prepare(
        'INSERT OR IGNORE INTO schema_migrations (version, applied_at) VALUES (?, ?)'
      ).run(version, Date.now());
    });
    applyMigration();
  }

  return latestVersion || '001_init';
}
