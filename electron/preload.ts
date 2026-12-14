import { contextBridge, ipcRenderer } from 'electron';

const api = {
  app: {
    getInfo: () => ipcRenderer.invoke('app:getInfo'),
  },
  settings: {
    getAll: () => ipcRenderer.invoke('settings:getAll'),
    update: (key: string, value: unknown) => ipcRenderer.invoke('settings:update', key, value),
    testNotification: () => ipcRenderer.invoke('settings:testNotification'),
  },
  dashboard: {
    getSummary: () => ipcRenderer.invoke('dashboard:getSummary'),
  },
  vocabulary: {
    listTopics: () => ipcRenderer.invoke('vocabulary:listTopics'),
    listEntries: (filters?: { topicSlug?: string; search?: string; page?: number; pageSize?: number }) =>
      ipcRenderer.invoke('vocabulary:listEntries', filters),
    getEntry: (id: number) => ipcRenderer.invoke('vocabulary:getEntry', id),
  },
  learning: {
    getMaterials: (module: 'toeic', topicOrPart?: string) =>
      ipcRenderer.invoke('learning:getMaterials', module, topicOrPart),
    getQuestions: (
      module: 'toeic',
      filters?: { topicOrPart?: string; bookmarkedOnly?: boolean; incorrectOnly?: boolean }
    ) => ipcRenderer.invoke('learning:getQuestions', module, filters),
  },
  practice: {
    submitAnswer: (questionId: string, selectedKey: string) =>
      ipcRenderer.invoke('practice:submitAnswer', questionId, selectedKey),
    toggleBookmark: (questionId: string) =>
      ipcRenderer.invoke('practice:toggleBookmark', questionId),
  },
  exam: {
    getActiveSession: () => ipcRenderer.invoke('exam:getActiveSession'),
    startOfficial: (module: 'toeic') =>
      ipcRenderer.invoke('exam:startOfficial', module),
    startCustom: (
      module: 'toeic',
      config: { questionCount: number; durationSeconds: number; topicsOrParts?: string[] }
    ) => ipcRenderer.invoke('exam:startCustom', module, config),
    saveAnswer: (sessionId: string, questionIndex: number, selectedKey: string) =>
      ipcRenderer.invoke('exam:saveAnswer', sessionId, questionIndex, selectedKey),
    toggleMark: (sessionId: string, questionIndex: number) =>
      ipcRenderer.invoke('exam:toggleMark', sessionId, questionIndex),
    nextSection: (sessionId: string) => ipcRenderer.invoke('exam:nextSection', sessionId),
    submit: (sessionId: string) => ipcRenderer.invoke('exam:submit', sessionId),
    getHistory: (module?: 'toeic') => ipcRenderer.invoke('exam:getHistory', module),
    getDetail: (sessionId: string) => ipcRenderer.invoke('exam:getDetail', sessionId),
    listToeicSets: () => ipcRenderer.invoke('exam:listToeicSets'),
    startToeicSet: (setCode: string) => ipcRenderer.invoke('exam:startToeicSet', setCode),
  },
  mistakes: {
    list: (filters?: {
      module?: 'toeic';
      topicOrPart?: string;
      reviewStatus?: 'unreviewed' | 'reviewing' | 'resolved';
      sortBy?: 'recent' | 'frequency';
    }) => ipcRenderer.invoke('mistakes:list', filters),
    updateStatus: (ids: string[], status: 'unreviewed' | 'reviewing' | 'resolved') =>
      ipcRenderer.invoke('mistakes:updateStatus', ids, status),
  },
  progress: {
    getStats: (days?: number) => ipcRenderer.invoke('progress:getStats', days),
  },
  backup: {
    list: () => ipcRenderer.invoke('backup:list'),
    create: () => ipcRenderer.invoke('backup:create'),
    pickAndValidate: () => ipcRenderer.invoke('backup:pickAndValidate'),
    validate: (filePath: string) => ipcRenderer.invoke('backup:validate', filePath),
    restore: (filePath: string) => ipcRenderer.invoke('backup:restore', filePath),
  },
  data: {
    listDatasets: () => ipcRenderer.invoke('data:listDatasets'),
    previewDataset: (datasetId: string) => ipcRenderer.invoke('data:previewDataset', datasetId),
    pickAndImportData: (module: 'toeic') => ipcRenderer.invoke('data:pickAndImportData', module),
    pickAndImportDocx: (meta: {
      name: string;
      module: 'toeic';
      source: string;
      version: string;
      publicationDate?: string;
      licenseInfo: string;
      topicOrPart: string;
      title: string;
    }) => ipcRenderer.invoke('data:pickAndImportDocx', meta),
    pickAndImportMedia: (subFolder?: string) =>
      ipcRenderer.invoke('data:pickAndImportMedia', subFolder),
    activateDataset: (datasetId: string) => ipcRenderer.invoke('data:activateDataset', datasetId),
    deleteDraft: (datasetId: string) => ipcRenderer.invoke('data:deleteDraft', datasetId),
  },
};

contextBridge.exposeInMainWorld('studyDesk', api);
