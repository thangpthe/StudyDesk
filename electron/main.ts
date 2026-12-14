import { app, BrowserWindow, protocol, net } from 'electron';
import path from 'node:path';
import fs from 'node:fs';
import { pathToFileURL } from 'node:url';
import { getDb, closeDb } from './infrastructure/db/connection';
import { runMigrations } from './infrastructure/db/migrator';
import { seedInitialData } from './infrastructure/db/seed';
import { registerIpcHandlers } from './ipc/registerIpc';
import { runDailyAutoBackupIfDue } from './infrastructure/backup/backupService';
import { startReminderScheduler } from './infrastructure/notifications/reminderService';
import { syncToeicQuestionOcean } from './core/toeicSyncService';

let mainWindow: BrowserWindow | null = null;

function registerMediaProtocol(): void {
  protocol.handle('studydesk-media', (request) => {
    const rawPath = request.url.replace('studydesk-media://', '');
    const decoded = decodeURIComponent(rawPath).replace(/^\/+/, '');
    const mediaRoot = path.join(app.getPath('userData'), 'media');
    const resolved = path.resolve(mediaRoot, decoded);

    // Chặn path traversal ra ngoài thư mục media nội bộ
    if (!resolved.startsWith(path.resolve(mediaRoot) + path.sep) || !fs.existsSync(resolved)) {
      return new Response('Not Found', { status: 404 });
    }
    return net.fetch(pathToFileURL(resolved).toString());
  });
}

function createWindow(): void {
  mainWindow = new BrowserWindow({
    width: 1280,
    height: 820,
    minWidth: 980,
    minHeight: 680,
    title: 'StudyDesk — Học tập & Luyện thi',
    backgroundColor: '#f6f7f9',
    webPreferences: {
      preload: path.join(__dirname, 'preload.js'),
      contextIsolation: true,
      nodeIntegration: false,
      sandbox: true,
    },
  });

  const devUrl = process.env.VITE_DEV_SERVER_URL || 'http://localhost:5173';
  if (!app.isPackaged) {
    mainWindow.loadURL(devUrl);
  } else {
    mainWindow.loadFile(path.join(__dirname, '../dist/index.html'));
  }

  mainWindow.on('closed', () => {
    mainWindow = null;
  });
}

app.whenReady().then(() => {
  registerMediaProtocol();

  const db = getDb();
  const schemaVersion = runMigrations(db);
  seedInitialData(db);
  registerIpcHandlers(schemaVersion);
  syncToeicQuestionOcean(db).catch((err) => {
    console.warn('TOEIC Question Ocean sync skipped:', err instanceof Error ? err.message : err);
  });
  runDailyAutoBackupIfDue(db, schemaVersion).catch((err) => {
    console.error('Auto backup error:', err);
  });
  startReminderScheduler(getDb);

  createWindow();

  app.on('activate', () => {
    if (BrowserWindow.getAllWindows().length === 0) {
      createWindow();
    }
  });
});

app.on('window-all-closed', () => {
  closeDb();
  if (process.platform !== 'darwin') {
    app.quit();
  }
});
