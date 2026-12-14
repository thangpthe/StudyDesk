import { ipcMain, app, dialog } from 'electron';
import path from 'node:path';
import { getDatabasePath, getDb } from '../infrastructure/db/connection';
import {
  getActiveQuestions,
  getLearningMaterials,
  toggleBookmark,
} from '../core/learningService';
import { submitPracticeAnswer } from '../core/practiceService';
import {
  advanceToeicSection,
  CustomExamConfig,
  getActiveExamSession,
  getExamDetail,
  getExamHistory,
  listToeicTestSets,
  saveExamAnswer,
  startCustomExam,
  startOfficialExam,
  startToeicSetExam,
  submitExam,
  toggleExamMarkReview,
} from '../core/examService';
import { listMistakes, updateMistakeStatus } from '../core/mistakeService';
import { getProgressStats } from '../core/progressService';
import {
  createBackup,
  listBackups,
  restoreBackupFile,
  validateBackupFile,
} from '../infrastructure/backup/backupService';
import {
  activateDataset,
  deleteDraftDataset,
  importDocxDataset,
  importMediaFiles,
  ImportMetadataInput,
  listDatasets,
  previewDataset,
} from '../core/dataManagerService';
import { showStudyReminderNotification } from '../infrastructure/notifications/reminderService';
import { ModuleType, ReviewStatus } from '../core/types';
import { getVocabularyEntry, listVocabularyEntries, listVocabularyTopics } from '../core/vocabularyService';

export function registerIpcHandlers(initialSchemaVersion: string): void {
  let schemaVersion = initialSchemaVersion;

  ipcMain.handle('app:getInfo', () => ({
    version: app.getVersion(),
    schemaVersion,
    dbPath: getDatabasePath(),
    platform: process.platform,
  }));

  ipcMain.handle('settings:getAll', () => {
    const db = getDb();
    const rows = db.prepare('SELECT key, value_json FROM app_settings').all() as Array<{
      key: string;
      value_json: string;
    }>;
    const result: Record<string, unknown> = {};
    for (const row of rows) {
      try {
        result[row.key] = JSON.parse(row.value_json);
      } catch {
        result[row.key] = row.value_json;
      }
    }
    return result;
  });

  ipcMain.handle('settings:update', (_event, key: string, value: unknown) => {
    const db = getDb();
    db.prepare(
      `INSERT INTO app_settings (key, value_json, updated_at)
       VALUES (?, ?, ?)
       ON CONFLICT(key) DO UPDATE SET value_json = excluded.value_json, updated_at = excluded.updated_at`
    ).run(key, JSON.stringify(value), Date.now());
  });

  ipcMain.handle('settings:testNotification', () => {
    return showStudyReminderNotification(getDb());
  });

  ipcMain.handle('dashboard:getSummary', () => {
    const db = getDb();
    const toeicTotal = (
      db
        .prepare(
          `SELECT COUNT(*) as c FROM questions q
           JOIN datasets d ON d.id = q.dataset_id
           WHERE q.module = 'toeic' AND d.status = 'active'`
        )
        .get() as { c: number }
    ).c;

    const toeicPracticed = (
      db
        .prepare(
          `SELECT COUNT(DISTINCT question_id) as c FROM practice_attempts WHERE module = 'toeic'`
        )
        .get() as { c: number }
    ).c;

    const mistakeUnreviewed = (
      db
        .prepare(`SELECT COUNT(*) as c FROM mistake_book WHERE review_status != 'resolved'`)
        .get() as { c: number }
    ).c;

    const recentExams = db
      .prepare(
        `SELECT id, module, mode, raw_score as rawScore, passed, completed_at as completedAt
         FROM exam_sessions
         WHERE status = 'completed' AND module = 'toeic'
         ORDER BY completed_at DESC
         LIMIT 5`
      )
      .all();

    return {
      toeicQuestionsTotal: toeicTotal,
      toeicPracticedCount: toeicPracticed,
      mistakeUnreviewedCount: mistakeUnreviewed,
      recentExams,
    };
  });

  ipcMain.handle('vocabulary:listTopics', () => listVocabularyTopics(getDb()));
  ipcMain.handle('vocabulary:listEntries', (_event, filters) => listVocabularyEntries(getDb(), filters));
  ipcMain.handle('vocabulary:getEntry', (_event, id: number) => getVocabularyEntry(getDb(), id));

  // Learning & Practice
  ipcMain.handle(
    'learning:getMaterials',
    (_event, module: ModuleType, topicOrPart?: string) => {
      return getLearningMaterials(getDb(), module, topicOrPart);
    }
  );

  ipcMain.handle(
    'learning:getQuestions',
    (
      _event,
      module: ModuleType,
      filters?: { topicOrPart?: string; bookmarkedOnly?: boolean; incorrectOnly?: boolean }
    ) => {
      return getActiveQuestions(getDb(), module, filters);
    }
  );

  ipcMain.handle('practice:toggleBookmark', (_event, questionId: string) => {
    return toggleBookmark(getDb(), questionId);
  });

  ipcMain.handle(
    'practice:submitAnswer',
    (_event, questionId: string, selectedKey: string) => {
      return submitPracticeAnswer(getDb(), questionId, selectedKey);
    }
  );

  // Exam Engine
  ipcMain.handle('exam:getActiveSession', () => {
    return getActiveExamSession(getDb());
  });

  ipcMain.handle('exam:startOfficial', (_event, module: ModuleType) => {
    return startOfficialExam(getDb(), module);
  });

  ipcMain.handle(
    'exam:startCustom',
    (_event, module: ModuleType, config: CustomExamConfig) => {
      return startCustomExam(getDb(), module, config);
    }
  );

  ipcMain.handle(
    'exam:saveAnswer',
    (_event, sessionId: string, questionIndex: number, selectedKey: string) => {
      saveExamAnswer(getDb(), sessionId, questionIndex, selectedKey);
    }
  );

  ipcMain.handle(
    'exam:toggleMark',
    (_event, sessionId: string, questionIndex: number) => {
      return toggleExamMarkReview(getDb(), sessionId, questionIndex);
    }
  );

  ipcMain.handle('exam:nextSection', (_event, sessionId: string) => {
    return advanceToeicSection(getDb(), sessionId);
  });

  ipcMain.handle('exam:submit', (_event, sessionId: string) => {
    return submitExam(getDb(), sessionId);
  });

  ipcMain.handle('exam:getHistory', (_event, module?: ModuleType) => {
    return getExamHistory(getDb(), module);
  });

  ipcMain.handle('exam:getDetail', (_event, sessionId: string) => {
    return getExamDetail(getDb(), sessionId);
  });

  ipcMain.handle('exam:listToeicSets', () => {
    return listToeicTestSets(getDb());
  });

  ipcMain.handle('exam:startToeicSet', (_event, setCode: string) => {
    return startToeicSetExam(getDb(), setCode);
  });

  // Mistake Book
  ipcMain.handle(
    'mistakes:list',
    (
      _event,
      filters?: {
        module?: ModuleType;
        topicOrPart?: string;
        reviewStatus?: ReviewStatus;
        sortBy?: 'recent' | 'frequency';
      }
    ) => {
      return listMistakes(getDb(), filters);
    }
  );

  ipcMain.handle(
    'mistakes:updateStatus',
    (_event, ids: string[], status: ReviewStatus) => {
      return updateMistakeStatus(getDb(), ids, status);
    }
  );

  // Progress
  ipcMain.handle('progress:getStats', (_event, days?: number) => {
    return getProgressStats(getDb(), days);
  });

  // Backup & Restore
  ipcMain.handle('backup:list', () => {
    return listBackups(getDb());
  });

  ipcMain.handle('backup:create', () => {
    return createBackup(getDb(), 'manual', schemaVersion);
  });

  ipcMain.handle('backup:pickAndValidate', async () => {
    const res = await dialog.showOpenDialog({
      title: 'Chọn tệp sao lưu StudyDesk',
      filters: [{ name: 'SQLite Database', extensions: ['db'] }],
      properties: ['openFile'],
    });
    if (res.canceled || res.filePaths.length === 0) {
      return null;
    }
    const filePath = res.filePaths[0];
    return {
      filePath,
      validation: validateBackupFile(filePath),
    };
  });

  ipcMain.handle('backup:validate', (_event, filePath: string) => {
    return validateBackupFile(filePath);
  });

  ipcMain.handle('backup:restore', (_event, filePath: string) => {
    const result = restoreBackupFile(filePath);
    schemaVersion = result.schemaVersion;
    return result;
  });

  // Data Manager
  ipcMain.handle('data:listDatasets', () => {
    return listDatasets(getDb());
  });

  ipcMain.handle('data:previewDataset', (_event, datasetId: string) => {
    return previewDataset(getDb(), datasetId);
  });

  ipcMain.handle(
    'data:pickAndImportDocx',
    async (
      _event,
      meta: ImportMetadataInput & { topicOrPart: string; title: string }
    ) => {
      const res = await dialog.showOpenDialog({
        title: 'Chọn tệp DOCX tài liệu học tập',
        filters: [{ name: 'Word Documents', extensions: ['docx', 'doc'] }],
        properties: ['openFile'],
      });
      if (res.canceled || res.filePaths.length === 0) return null;
    return importDocxDataset(getDb(), res.filePaths[0], meta);
    }
  );

  ipcMain.handle('data:pickAndImportData', async (_event, module: ModuleType) => {
    const res = await dialog.showOpenDialog({
      title: 'Nhập dữ liệu StudyDesk',
      filters: [{ name: 'DOCX, MP3 và hình ảnh', extensions: ['docx', 'mp3', 'png', 'jpg', 'jpeg', 'webp', 'gif', 'svg'] }],
      properties: ['openFile', 'multiSelections'],
    });
    if (res.canceled || res.filePaths.length === 0) return null;
    const docx = res.filePaths.find((filePath) => path.extname(filePath).toLowerCase() === '.docx');
    if (docx) {
      return {
        kind: 'dataset',
        value: importDocxDataset(getDb(), docx, {
          name: `${module.toUpperCase()} - ${path.basename(docx, path.extname(docx))}`,
          module,
          source: 'Tệp cục bộ',
          version: '1.0.0',
          licenseInfo: 'Sử dụng cá nhân',
        }),
      };
    }
    return { kind: 'media', value: importMediaFiles(res.filePaths, 'toeic') };
  });

  ipcMain.handle('data:pickAndImportMedia', async (_event, subFolder?: string) => {
    const res = await dialog.showOpenDialog({
      title: 'Chọn tệp âm thanh MP3 hoặc Hình ảnh',
      filters: [
        {
          name: 'Audio & Images',
          extensions: ['mp3', 'png', 'jpg', 'jpeg', 'webp', 'gif', 'svg'],
        },
      ],
      properties: ['openFile', 'multiSelections'],
    });
    if (res.canceled || res.filePaths.length === 0) return [];
    return importMediaFiles(res.filePaths, subFolder || 'toeic');
  });

  ipcMain.handle('data:activateDataset', (_event, datasetId: string) => {
    activateDataset(getDb(), datasetId);
  });

  ipcMain.handle('data:deleteDraft', (_event, datasetId: string) => {
    deleteDraftDataset(getDb(), datasetId);
  });
}
