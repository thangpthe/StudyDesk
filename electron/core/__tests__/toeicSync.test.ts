import { describe, expect, it } from 'vitest';
import Database from 'better-sqlite3';
import fs from 'node:fs';
import path from 'node:path';
import { syncToeicQuestionOcean } from '../toeicSyncService';
import { listToeicTestSets, startOfficialExam, startToeicSetExam, submitExam } from '../examService';

function createDb(): Database.Database {
  const db = new Database(':memory:');
  db.exec(fs.readFileSync(path.resolve(__dirname, '../../infrastructure/db/migrations/001_init.sql'), 'utf8'));
  db.exec(fs.readFileSync(path.resolve(__dirname, '../../infrastructure/db/migrations/002_listening_groups.sql'), 'utf8'));
  return db;
}

const sourceText = `window.BUILTIN_BANK = [{"id":"P2-001","part":"2","prompt":"Choose the best response.","audioText":"Where is the meeting?","choices":["At nine.","In Room B.","Tomorrow."],"answer":1,"explanation":"Where asks for a place."},{"id":"P5-001","part":"5","prompt":"Choose the correct answer.","choices":["is","are","was","be"],"answer":0,"explanation":"Subject is singular."}];`;

describe('TOEIC Question Ocean sync', () => {
  it('imports the public question bank into a TOEIC draft dataset', async () => {
    const db = createDb();
    const result = await syncToeicQuestionOcean(db, async () => new Response(sourceText));

    expect(result.imported).toBe(2);
    expect(result.skipped).toBe(false);
    expect(db.prepare('SELECT COUNT(*) as count FROM questions WHERE module = \'toeic\'').get()).toEqual({ count: 2 });
    expect(db.prepare('SELECT topic_or_part, question_text FROM questions WHERE id LIKE \'%P2-001\'').get()).toEqual({ topic_or_part: 'part2', question_text: 'Where is the meeting?' });
  });

  it('does not create a duplicate dataset for the same source version', async () => {
    const db = createDb();
    const fetcher = async () => new Response(sourceText);
    await syncToeicQuestionOcean(db, fetcher);
    const second = await syncToeicQuestionOcean(db, fetcher);

    expect(second.skipped).toBe(true);
    expect(db.prepare('SELECT COUNT(*) as count FROM datasets WHERE source LIKE \'%toeic-question-ocean%\'').get()).toEqual({ count: 1 });
  });

  it('loads 10 diverse TOEIC sets (200 questions) and supports Official 200-question TOEIC exam', () => {
    const db = createDb();
    const now = Date.now();
    db.prepare(
      `INSERT INTO datasets (id, name, module, source, version, import_date, status, is_sample)
       VALUES ('ds-toeic-test', 'TOEIC Active', 'toeic', 'seed', '1.0.0', ?, 'active', 1)`
    ).run(now);
    db.prepare(
      `INSERT INTO exam_rules (id, module, name, version, is_active, config_json, created_at)
       VALUES ('rule-toeic-v1', 'toeic', 'TOEIC Official', '1.0.0', 1, ?, ?)`
    ).run(
      JSON.stringify({
        listening: { totalQuestions: 100, durationSeconds: 45 * 60 },
        reading: { totalQuestions: 100, durationSeconds: 75 * 60 },
      }),
      now
    );

    db.exec(
      fs.readFileSync(
        path.resolve(__dirname, '../../infrastructure/db/migrations/007_toeic_10_diverse_tests.sql'),
        'utf8'
      )
    );

    const countRow = db
      .prepare("SELECT COUNT(*) as c FROM questions WHERE module = 'toeic'")
      .get() as { c: number };
    expect(countRow.c).toBe(200);

    const session = startOfficialExam(db, 'toeic');
    expect(session.questions).toHaveLength(200);
    expect(session.currentSection).toBe('listening');
    submitExam(db, session.id);

    db.exec(
      fs.readFileSync(
        path.resolve(__dirname, '../../infrastructure/db/migrations/009_toeic_reading_bank_p567.sql'),
        'utf8'
      )
    );

    const sets = listToeicTestSets(db);
    expect(sets.length).toBeGreaterThanOrEqual(3);
    expect(sets[0].setCode).toBe('01');
    expect(sets[0].listeningCount).toBe(0);
    expect(sets[0].part5Count).toBeGreaterThan(0);
    expect(sets[0].part6Count).toBeGreaterThan(0);
    expect(sets[0].part7Count).toBeGreaterThan(0);
    expect(sets[0].lastAttempt).toBeNull();

    const set01 = startToeicSetExam(db, '01');
    expect(set01.questions.length).toBeGreaterThan(0);
    expect(set01.currentSection).toBe('reading');
    expect(set01.questions.every((q) => ['part5', 'part6', 'part7'].includes(q.snapshot.topicOrPart))).toBe(true);
    submitExam(db, set01.id);

    const updatedSets = listToeicTestSets(db);
    expect(updatedSets[0].lastAttempt).not.toBeNull();
    expect(updatedSets[0].lastAttempt?.totalQuestions).toBe(set01.questions.length);
  });
});
