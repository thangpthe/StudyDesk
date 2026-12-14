import Database from 'better-sqlite3';
import fs from 'node:fs';
import path from 'node:path';
import { app } from 'electron';

let dbInstance: Database.Database | null = null;

export function getDatabasePath(): string {
  const userDataDir = app.getPath('userData');
  const dbDir = path.join(userDataDir, 'data');
  if (!fs.existsSync(dbDir)) {
    fs.mkdirSync(dbDir, { recursive: true });
  }
  return path.join(dbDir, 'studydesk.db');
}

export function getDb(): Database.Database {
  if (dbInstance) {
    return dbInstance;
  }
  const dbPath = getDatabasePath();
  dbInstance = new Database(dbPath);
  dbInstance.pragma('journal_mode = WAL');
  dbInstance.pragma('foreign_keys = ON');
  return dbInstance;
}

export function closeDb(): void {
  if (dbInstance) {
    dbInstance.close();
    dbInstance = null;
  }
}
