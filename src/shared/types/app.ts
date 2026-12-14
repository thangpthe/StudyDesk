export type NavPageId =
  | 'dashboard'
  | 'toeic'
  | 'history'
  | 'settings';

export type ThemeMode = 'light' | 'dark';
export type ModuleType = 'toeic';
export type ExamMode = 'official' | 'custom';
export type ReviewStatus = 'unreviewed' | 'reviewing' | 'resolved';

export interface QuestionOption {
  key: string;
  text: string;
}

export interface QuestionItem {
  id: string;
  datasetId: string;
  module: ModuleType;
  topicOrPart: string;
  passageId: string | null;
  passageTitle: string | null;
  passageContent: string | null;
  passageAudioPath: string | null;
  passageImagePath: string | null;
  questionText: string;
  options: QuestionOption[];
  correctKey: string;
  explanation: string;
  isCritical: boolean;
  imagePath: string | null;
  audioPath: string | null;
  listeningGroupId: string | null;
  listeningTranscript: string | null;
  orderInPassage: number;
  isBookmarked: boolean;
}

export interface LearningMaterial {
  id: string;
  datasetId: string;
  module: ModuleType;
  topicOrPart: string;
  title: string;
  contentText: string;
  mediaPaths: string[];
  sortOrder: number;
}

export interface PracticeSubmitResult {
  attemptId: string;
  isCorrect: boolean;
  correctKey: string;
  explanation: string;
}

export interface ExamSessionQuestion {
  id: string;
  questionIndex: number;
  questionId: string;
  snapshot: QuestionItem;
  selectedKey: string | null;
  isMarkedReview: boolean;
  isCorrect: boolean | null;
  answeredAt: number | null;
}

export interface ExamSessionView {
  id: string;
  module: ModuleType;
  mode: ExamMode;
  status: 'in_progress' | 'completed';
  datasetId: string;
  datasetVersion: string;
  examRuleId: string | null;
  examRuleVersion: string | null;
  config: Record<string, unknown>;
  startedAt: number;
  expiresAt: number;
  currentSection: 'listening' | 'reading' | null;
  sectionStartedAt: number | null;
  sectionExpiresAt: number | null;
  currentQuestionIndex: number;
  completedAt: number | null;
  rawScore: number | null;
  listeningRawScore: number | null;
  readingRawScore: number | null;
  estimatedScore: {
    listening: number;
    reading: number;
    total: number;
    source: string;
  } | null;
  passed: boolean | null;
  questions: ExamSessionQuestion[];
}

export interface ExamHistoryItem {
  id: string;
  module: ModuleType;
  mode: ExamMode;
  datasetVersion: string;
  examRuleVersion: string | null;
  startedAt: number;
  completedAt: number;
  rawScore: number;
  listeningRawScore: number | null;
  readingRawScore: number | null;
  estimatedScoreJson: string | null;
  passed: number | null;
  totalQuestions: number;
}

export interface ToeicTestSetSummary {
  setCode: string;
  title: string;
  questionCount: number;
  listeningCount: number;
  readingCount: number;
  part5Count: number;
  part6Count: number;
  part7Count: number;
  durationSeconds: number;
  lastAttempt: {
    sessionId: string;
    rawScore: number;
    totalQuestions: number;
    completedAt: number;
  } | null;
}

export interface MistakeEntry {
  id: string;
  questionId: string;
  module: ModuleType;
  topicOrPart: string;
  datasetId: string;
  errorCount: number;
  lastWrongAt: number;
  reviewStatus: ReviewStatus;
  lastReviewedAt: number | null;
  questionText: string;
  options: QuestionOption[];
  correctKey: string;
  explanation: string;
  isCritical: boolean;
}

export interface ProgressStats {
  daily: Array<{ date: string; total: number; correct: number }>;
  topicStats: Array<{
    module: ModuleType;
    topicOrPart: string;
    totalAttempts: number;
    correctAttempts: number;
    accuracyPercent: number;
  }>;
  practiceTotals: Array<{ module: ModuleType; total: number; correct: number }>;
}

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

export interface DatasetInfo {
  id: string;
  name: string;
  module: ModuleType;
  source: string;
  version: string;
  publicationDate: string | null;
  importDate: number;
  licenseInfo: string | null;
  formatVersion: string;
  status: 'draft' | 'active' | 'archived';
  isSample: boolean;
  questionCount: number;
  materialCount: number;
}

export interface DatasetPreview {
  dataset: DatasetInfo;
  sampleQuestions: Array<{
    id: string;
    topicOrPart: string;
    questionText: string;
    correctKey: string;
    isCritical: boolean;
  }>;
  sampleMaterials: Array<{
    id: string;
    topicOrPart: string;
    title: string;
  }>;
  validationErrors: string[];
}

export interface DashboardSummary {
  toeicQuestionsTotal: number;
  toeicPracticedCount: number;
  mistakeUnreviewedCount: number;
  recentExams: Array<{
    id: string;
    module: ModuleType;
    mode: ExamMode;
    rawScore: number | null;
    passed: number | null;
    completedAt: number | null;
  }>;
}

export interface VocabularyTopic {
  slug: string;
  name: string;
  entryCount: number;
}

export interface VocabularyExample {
  order: 1 | 2;
  englishText: string;
  vietnameseText: string;
}

export interface VocabularyEntrySummary {
  id: number;
  word: string;
  partOfSpeech: string;
  vietnameseMeaning: string;
  topicSlug: string;
  topicName: string;
}

export interface VocabularyEntry extends VocabularyEntrySummary {
  ipaUk: string;
  ipaUs: string;
  englishMeaning: string;
  examples: VocabularyExample[];
  source: { name: string; url: string; license: string; attribution: string };
}

export interface StudyDeskWindowApi {
  app: {
    getInfo: () => Promise<{
      version: string;
      schemaVersion: string;
      dbPath: string;
      platform: string;
    }>;
  };
  settings: {
    getAll: () => Promise<Record<string, unknown>>;
    update: (key: string, value: unknown) => Promise<void>;
    testNotification: () => Promise<boolean>;
  };
  dashboard: {
    getSummary: () => Promise<DashboardSummary>;
  };
  vocabulary: {
    listTopics: () => Promise<VocabularyTopic[]>;
    listEntries: (filters?: { topicSlug?: string; search?: string; page?: number; pageSize?: number }) => Promise<{
      items: VocabularyEntrySummary[];
      total: number;
      page: number;
      pageSize: number;
    }>;
    getEntry: (id: number) => Promise<VocabularyEntry | null>;
  };
  learning: {
    getMaterials: (module: ModuleType, topicOrPart?: string) => Promise<LearningMaterial[]>;
    getQuestions: (
      module: ModuleType,
      filters?: { topicOrPart?: string; bookmarkedOnly?: boolean; incorrectOnly?: boolean }
    ) => Promise<QuestionItem[]>;
  };
  practice: {
    submitAnswer: (questionId: string, selectedKey: string) => Promise<PracticeSubmitResult>;
    toggleBookmark: (questionId: string) => Promise<boolean>;
  };
  exam: {
    getActiveSession: () => Promise<{
      activeSession: ExamSessionView | null;
      autoSubmittedSession: ExamSessionView | null;
    }>;
    startOfficial: (module: ModuleType) => Promise<ExamSessionView>;
    startCustom: (
      module: ModuleType,
      config: { questionCount: number; durationSeconds: number; topicsOrParts?: string[] }
    ) => Promise<ExamSessionView>;
    saveAnswer: (sessionId: string, questionIndex: number, selectedKey: string) => Promise<void>;
    toggleMark: (sessionId: string, questionIndex: number) => Promise<boolean>;
    nextSection: (sessionId: string) => Promise<ExamSessionView>;
    submit: (sessionId: string) => Promise<ExamSessionView>;
    getHistory: (module?: ModuleType) => Promise<ExamHistoryItem[]>;
    getDetail: (sessionId: string) => Promise<ExamSessionView | null>;
    listToeicSets: () => Promise<ToeicTestSetSummary[]>;
    startToeicSet: (setCode: string) => Promise<ExamSessionView>;
  };
  mistakes: {
    list: (filters?: {
      module?: ModuleType;
      topicOrPart?: string;
      reviewStatus?: ReviewStatus;
      sortBy?: 'recent' | 'frequency';
    }) => Promise<MistakeEntry[]>;
    updateStatus: (ids: string[], status: ReviewStatus) => Promise<number>;
  };
  progress: {
    getStats: (days?: number) => Promise<ProgressStats>;
  };
  backup: {
    list: () => Promise<BackupEntry[]>;
    create: () => Promise<BackupEntry>;
    pickAndValidate: () => Promise<{ filePath: string; validation: BackupValidationResult } | null>;
    validate: (filePath: string) => Promise<BackupValidationResult>;
    restore: (filePath: string) => Promise<{ schemaVersion: string }>;
  };
  data: {
    listDatasets: () => Promise<DatasetInfo[]>;
    previewDataset: (datasetId: string) => Promise<DatasetPreview | null>;
    pickAndImportData: (module: ModuleType) => Promise<{
      kind: 'dataset' | 'media';
      value: DatasetInfo | string[];
    } | null>;
    pickAndImportDocx: (meta: {
      name: string;
      module: ModuleType;
      source: string;
      version: string;
      publicationDate?: string;
      licenseInfo: string;
      topicOrPart: string;
      title: string;
    }) => Promise<DatasetInfo | null>;
    pickAndImportMedia: (subFolder?: string) => Promise<string[]>;
    activateDataset: (datasetId: string) => Promise<void>;
    deleteDraft: (datasetId: string) => Promise<void>;
  };
}

declare global {
  interface Window {
    studyDesk?: StudyDeskWindowApi;
  }
}
