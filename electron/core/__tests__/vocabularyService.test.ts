import { describe, expect, it } from 'vitest';
import { mergeLegacyVocabulary } from '../vocabularyService';

describe('mergeLegacyVocabulary', () => {
  it('keeps old terms that are not already in the rich vocabulary set', () => {
    const result = mergeLegacyVocabulary([
      { id: 'old-1', title: 'Từ cũ', contentText: 'client: khách hàng\nmeet a deadline: kịp hạn\n' },
    ], new Set(['client']));

    expect(result).toHaveLength(1);
    expect(result[0]).toMatchObject({ word: 'meet a deadline', vietnameseMeaning: 'kịp hạn', sourceTitle: 'Từ cũ' });
  });
});
