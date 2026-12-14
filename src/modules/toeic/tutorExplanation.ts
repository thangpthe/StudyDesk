import { QuestionOption } from '@/shared/types/app';

export interface TutorExplanation {
  analysis: string;
  grammarStructure?: string;
  translation?: string;
}

function detectPartOfSpeech(word: string): string | undefined {
  const code = word.match(/\((n|v|adj|adv|prep|conj|pron|modal)\.?\)/i)?.[1]?.toLowerCase();
  if (code) return ({ n: 'Danh từ', v: 'Động từ', adj: 'Tính từ', adv: 'Trạng từ', prep: 'Giới từ', conj: 'Liên từ', pron: 'Đại từ', modal: 'Động từ khuyết thiếu' } as Record<string, string>)[code];
  return detectWordTypeFromSuffix(word) ?? undefined;
}

function detectTense(questionText: string, completedSentence: string): string | undefined {
  const text = `${questionText} ${completedSentence}`.toLowerCase();
  if (/\b(must|should|can|could|will|would|may|might|shall)\b/.test(text)) return 'Động từ khuyết thiếu + động từ nguyên mẫu';
  if (/\b(has|have)\b.*\b\w+(ed|en)\b|\b(since|for|already|yet|recently)\b/.test(text)) return 'Hiện tại hoàn thành';
  if (/\b(was|were|did)\b|\b(yesterday|ago|last\s+(week|month|year))\b|\b\w+ed\b/.test(text)) return 'Quá khứ đơn';
  if (/\b(will|shall|be going to)\b/.test(text)) return 'Tương lai đơn';
  if (/\b(am|is|are)\s+\w+ing\b/.test(text)) return 'Hiện tại tiếp diễn';
  if (/\b(am|is|are|do|does)\b|\b\w+s\b/.test(text)) return 'Hiện tại đơn';
  return undefined;
}

function detectWordTypeFromSuffix(word: string): string | null {
  const w = word.trim().toLowerCase();
  if (!w || w.includes(' ')) return null;
  if (/(tion|sion|ment|ness|ity|ance|ence|ship)$/.test(w)) return 'Danh từ';
  if (/ly$/.test(w) && !/(friendly|early|daily|weekly|monthly)$/.test(w)) {
    return 'Trạng từ';
  }
  if (/(able|ible|ive|ous|ful|less|ical|ent|ant)$/.test(w)) return 'Tính từ';
  if (/ing$/.test(w)) return 'V-ing (danh động từ / hiện tại phân từ)';
  if (/ed$/.test(w)) return 'V-ed (quá khứ / phân từ 2)';
  return null;
}

function detectStructureAndContext(questionText: string, correctText: string): {
  reason: string;
  structure?: string;
} {
  const normalized = questionText.replace(/_{2,}/g, '___');
  const lower = normalized.toLowerCase();

  if (/\b(must|should|can|could|will|would|may|might|shall)\s+___/.test(lower)) {
    return {
      reason: `Trước chỗ trống có động từ khuyết thiếu nên loại các phương án chia thì (-ed/-ing) hoặc danh từ/tính từ, giữ lại động từ nguyên mẫu "${correctText}".`,
      structure: 'Modal (must/should/can/will...) + V-inf',
    };
  }
  if (/\b(because of|due to|despite|in spite of)\b/.test(lower) || /\b(because of|despite)\b/i.test(correctText)) {
    return {
      reason: `Phía sau là cụm danh từ nên loại các liên từ nối mệnh đề (because/although), chọn giới từ "${correctText}".`,
      structure: 'Because of / Despite + N / V-ing  ≠  Because / Although + S + V',
    };
  }
  if (/\b(a|an|the|this|that|these|those|my|your|his|her|our|their|its)\s+___/.test(lower)) {
    return {
      reason: `Sau mạo từ hoặc tính từ sở hữu cần danh từ/cụm danh từ, nên loại các phương án là động từ chia thì hoặc trạng từ.`,
      structure: 'Mạo từ / Tính từ sở hữu + (Adj) + Danh từ',
    };
  }
  if (/\b(is|are|was|were|be|been|become|seem|remain)\s+___/.test(lower)) {
    return {
      reason: `Sau động từ "to be" / linking verb cần tính từ hoặc V-ed/V-ing, loại các phương án trạng từ hoặc động từ nguyên mẫu.`,
      structure: 'Be / Linking verb + Adj (hoặc V-ed / V-ing)',
    };
  }
  if (/\b(in|on|at|for|by|with|from|about|without|after|before)\s+___/.test(lower)) {
    return {
      reason: `Sau giới từ chỉ đi với danh từ hoặc V-ing, nên loại động từ nguyên mẫu và động từ chia thì.`,
      structure: 'Giới từ + Danh từ / V-ing',
    };
  }
  if (/\bto\s+___/.test(lower)) {
    return {
      reason: `Sau "to" chỉ mục đích cần động từ nguyên mẫu, loại các phương án danh từ hoặc chia -ing/-ed.`,
      structure: 'to + V-inf',
    };
  }
  if (/\b(since|for|already|yet|recently|lately|so far)\b/.test(lower)) {
    return {
      reason: `Câu có dấu hiệu thời gian kéo dài tới hiện tại, loại thì quá khứ đơn/tương lai đơn để chọn hiện tại hoàn thành.`,
      structure: 'S + have/has + V3/ed (since / for / already / yet)',
    };
  }
  if (/\b(yesterday|ago|last\s+(year|month|week))\b/.test(lower)) {
    return {
      reason: `Có mốc thời gian đã kết thúc trong quá khứ nên loại các thì hiện tại/tương lai, chọn quá khứ đơn.`,
      structure: 'S + V2/ed (yesterday / last... / ago)',
    };
  }
  return {
    reason: `Xét vị trí ngữ pháp và nghĩa quanh chỗ trống để loại các phương án sai loại từ hoặc sai ngữ cảnh, chọn "${correctText}".`,
  };
}

function buildCompletedEnglishPhrase(questionText: string, correctText: string): string {
  if (/_{2,}/.test(questionText)) {
    return questionText.replace(/_{2,}/g, correctText).trim();
  }
  return correctText.trim();
}

export function buildQuestionTutorExplanation(params: {
  questionText: string;
  options: QuestionOption[];
  correctKey: string;
  explanation?: string;
}): TutorExplanation {
  const correctOpt = params.options.find((o) => o.key === params.correctKey);
  const correctText = correctOpt?.text ?? params.correctKey;

  const { reason, structure } = detectStructureAndContext(params.questionText, correctText);

  const eliminatedList = params.options
    .filter((o) => o.key !== params.correctKey)
    .map((o) => {
      const pos = detectWordTypeFromSuffix(o.text);
      return pos ? `Loại ${o.key} (${o.text}: ${pos})` : `Loại ${o.key} (${o.text})`;
    });

  const elimination =
    eliminatedList.length > 0
      ? `${reason} (${eliminatedList.slice(0, 3).join('; ')}).`
      : reason;

  const englishPhrase = buildCompletedEnglishPhrase(params.questionText, correctText);

  const cleanedExisting = params.explanation?.trim();
  const isRedundant =
    !cleanedExisting ||
    cleanedExisting.toLowerCase() === correctText.toLowerCase() ||
    cleanedExisting === params.correctKey;

  // Tách phần giải nghĩa cụm/từ và nghĩa cả câu nếu có dấu xuống dòng hoặc "Nghĩa:"
  let vietnameseMeaning: string | undefined;
  let sentenceMeaning: string | undefined;

  if (!isRedundant && cleanedExisting) {
    const lines = cleanedExisting.split(/\n+/).map((l) => l.trim()).filter(Boolean);
    if (lines.length >= 2) {
      vietnameseMeaning = lines[0];
      sentenceMeaning = lines.slice(1).join(' ');
    } else {
      vietnameseMeaning = cleanedExisting;
    }
  }

  const partOfSpeech = detectPartOfSpeech(correctText) ?? (structure?.includes('V-inf') ? 'Động từ nguyên mẫu' : undefined);
  const tense = detectTense(params.questionText, englishPhrase);
  const details = [vietnameseMeaning && `Gợi ý nghĩa: ${vietnameseMeaning}`, partOfSpeech && `Loại từ: ${partOfSpeech}`, tense && `Thì/cách dùng: ${tense}`].filter(Boolean).join('. ');
  return {
    analysis: [elimination, details].filter(Boolean).join(' '),
    grammarStructure: structure,
    translation: sentenceMeaning,
  };
}

export function buildVocabTutorExplanation(params: {
  word: string;
  meaning: string;
  topicTitle?: string;
  sentenceMeaning?: string;
}): TutorExplanation {
  const w = params.word.trim();
  const isPhrase = w.includes(' ');
  const pos = detectWordTypeFromSuffix(w);

  if (isPhrase) {
    return {
      analysis: `Đây là cụm cố định (collocation) trong ${params.topicTitle || 'TOEIC'}. Nghĩa: ${params.meaning || 'Chưa có dữ liệu nghĩa'}. Loại từ: Cụm từ cố định.`,
      grammarStructure: `${w} (cụm từ cố định)`,
      translation: params.sentenceMeaning,
    };
  }

  if (pos) {
    const structure = pos === 'Danh từ'
      ? 'Mạo từ / Tính từ sở hữu / Giới từ + Danh từ'
      : pos === 'Trạng từ'
        ? 'Động từ + Trạng từ  |  Trạng từ + Tính từ / V-ed'
        : pos === 'Tính từ'
          ? 'Tính từ + Danh từ  |  Be + Tính từ'
          : 'Chú ý chia đúng thì theo chủ ngữ và mốc thời gian';

    return {
      analysis: `Nhận diện hậu tố "${w}" thuộc nhóm ${pos}, giúp loại nhanh các đáp án khác loại từ. Nghĩa: ${params.meaning || 'Chưa có dữ liệu nghĩa'}.`,
      grammarStructure: structure,
      translation: params.sentenceMeaning,
    };
  }

  return {
    analysis: `Phân biệt "${w}" với các từ dễ nhầm trong chủ đề ${params.topicTitle || 'TOEIC công sở'} dựa vào ngữ cảnh câu. Nghĩa: ${params.meaning || 'Chưa có dữ liệu nghĩa'}.`,
    translation: params.sentenceMeaning,
  };
}
