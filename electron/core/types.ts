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
