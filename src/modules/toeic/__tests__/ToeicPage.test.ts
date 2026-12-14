import { describe, expect, it } from 'vitest';
import { formatGrammarPractice, formatGrammarSections, formatVocabularyEntries, getAdjacentMaterialIds } from '../ToeicPage';
import { extractVocabPool } from '../ToeicMiniGames';
import { buildQuestionTutorExplanation, buildVocabTutorExplanation } from '../tutorExplanation';

describe('formatGrammarSections', () => {
  it('groups explicit grammar headings and keeps their content', () => {
    const sections = formatGrammarSections(
      'Quy tắc:\nThe subject and verb must agree.\n\nCấu trúc:\nSubject + verb.\n\nVí dụ:\nThe manager works here.\n\nMẹo:\nCheck the subject first.'
    );

    expect(sections).toEqual([
      { label: 'Quy tắc', text: 'The subject and verb must agree.' },
      { label: 'Cấu trúc', text: 'Subject + verb.' },
      { label: 'Ví dụ', text: 'The manager works here.' },
      { label: 'Mẹo', text: 'Check the subject first.' },
    ]);
  });

  it('creates useful sections for the current bullet-style lessons', () => {
    const sections = formatGrammarSections(
      'Xác định vị trí trống cần danh từ hay động từ.\n\n• be + adjective\n• verb + adverb\n\nMẹo: nhìn từ ngay trước và sau chỗ trống.'
    );

    expect(sections.map((section) => section.label)).toEqual(['Quy tắc', 'Điểm cần nhớ', 'Mẹo']);
    expect(sections[1].text).toContain('be + adjective');
  });

  it('falls back safely for plain or empty content', () => {
    expect(formatGrammarSections('Một quy tắc đơn giản.')).toEqual([
      { label: 'Quy tắc', text: 'Một quy tắc đơn giản.' },
    ]);
    expect(formatGrammarSections('   ')).toEqual([]);
  });

  it('returns previous and next lesson ids for detail-page navigation', () => {
    expect(getAdjacentMaterialIds(['grammar-1', 'grammar-2', 'grammar-3'], 'grammar-2')).toEqual({
      previousId: 'grammar-1',
      nextId: 'grammar-3',
    });
    expect(getAdjacentMaterialIds(['grammar-1', 'grammar-2'], 'grammar-1')).toEqual({
      previousId: null,
      nextId: 'grammar-2',
    });
  });

  it('converts vocabulary lines into word and meaning entries', () => {
    expect(formatVocabularyEntries('agenda: chương trình nghị sự\n\nmeet a deadline: kịp hạn chót\nplain line')).toEqual([
      { word: 'agenda', meaning: 'chương trình nghị sự' },
      { word: 'meet a deadline', meaning: 'kịp hạn chót' },
      { word: 'plain line', meaning: '' },
    ]);
  });

  it('treats literal backslash-n separators as separate vocabulary lines', () => {
    expect(formatVocabularyEntries('agenda: chương trình nghị sự\\nappointment: cuộc hẹn')).toEqual([
      { word: 'agenda', meaning: 'chương trình nghị sự' },
      { word: 'appointment', meaning: 'cuộc hẹn' },
    ]);
  });

  it('turns open grammar corrections into practice questions', () => {
    const practice = formatGrammarPractice('Sai: She go to work.\\nĐúng: She goes to work.\\nGiải thích: He/she/it takes -s.\\nCấp độ: A1');

    expect(practice).toEqual([{
      id: 'grammar-practice-1',
      prompt: 'Chọn câu đúng:',
      options: [
        { key: 'A', text: 'She go to work.' },
        { key: 'B', text: 'She goes to work.' },
      ],
      correctKey: 'B',
      explanation: 'He/she/it takes -s.',
    }]);
  });

  it('extracts clean unique vocabulary words for mini games 1 and 3', () => {
    const pool = extractVocabPool([
      {
        id: 'm1',
        datasetId: 'ds1',
        module: 'toeic',
        topicOrPart: 'vocabulary',
        title: 'Office',
        contentText: '- deadline (n): hạn chót\n- submit (v): nộp\nagenda: chương trình nghị sự\nagenda: chương trình nghị sự',
        mediaPaths: [],
        sortOrder: 1,
      },
    ]);

    expect(pool.map((p) => ({ word: p.word, meaning: p.meaning }))).toEqual([
      { word: 'deadline', meaning: 'hạn chót' },
      { word: 'submit', meaning: 'nộp' },
      { word: 'agenda', meaning: 'chương trình nghị sự' },
    ]);
  });

  it('builds elimination-first and structure explanations offline', () => {
    const qTutor = buildQuestionTutorExplanation({
      questionText: 'All employees must _______ their receipts by Friday.',
      options: [
        { key: 'A', text: 'submit' },
        { key: 'B', text: 'submission' },
        { key: 'C', text: 'submitting' },
        { key: 'D', text: 'submitted' },
      ],
      correctKey: 'A',
      explanation: 'submit: nộp\nTất cả nhân viên phải nộp biên lai trước thứ Sáu.',
    });

    expect(qTutor.analysis).toContain('Loại B');
    expect(qTutor.grammarStructure).toContain('Modal');
    expect(qTutor.translation).toBe('Tất cả nhân viên phải nộp biên lai trước thứ Sáu.');

    const vTutor = buildVocabTutorExplanation({
      word: 'meet a deadline',
      meaning: 'kịp hạn chót',
      topicTitle: 'Collocations',
    });

    expect(vTutor.analysis).toContain('collocation');
    expect(vTutor.grammarStructure).toContain('meet a deadline');
    expect(vTutor.analysis).toContain('Nghĩa: kịp hạn chót');
  });
});
