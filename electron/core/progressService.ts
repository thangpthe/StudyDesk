import Database from 'better-sqlite3';
import { ModuleType } from './types';

export interface DailyProgressPoint {
  date: string;
  total: number;
  correct: number;
}

export interface TopicStat {
  module: ModuleType;
  topicOrPart: string;
  totalAttempts: number;
  correctAttempts: number;
  accuracyPercent: number;
}

export function getProgressStats(db: Database.Database, days = 30) {
  const since = Date.now() - days * 24 * 60 * 60 * 1000;

  const daily = db
    .prepare(
      `SELECT date, SUM(total) as total, SUM(correct) as correct
       FROM (
         SELECT strftime('%Y-%m-%d', attempted_at / 1000, 'unixepoch', 'localtime') as date,
                COUNT(*) as total,
                SUM(is_correct) as correct
         FROM practice_attempts
         WHERE attempted_at >= ? AND module = 'toeic'
         GROUP BY date

         UNION ALL

         SELECT strftime('%Y-%m-%d', COALESCE(eq.answered_at, es.completed_at) / 1000, 'unixepoch', 'localtime') as date,
                COUNT(*) as total,
                SUM(COALESCE(eq.is_correct, 0)) as correct
         FROM exam_session_questions eq
         JOIN exam_sessions es ON es.id = eq.session_id
         WHERE es.status = 'completed'
           AND es.module = 'toeic'
           AND COALESCE(eq.answered_at, es.completed_at) >= ?
         GROUP BY date
       )
       GROUP BY date
       ORDER BY date ASC`
    )
    .all(since, since) as DailyProgressPoint[];

  const topicStatsRaw = db
    .prepare(
      `SELECT module, topicOrPart,
              SUM(totalAttempts) as totalAttempts,
              SUM(correctAttempts) as correctAttempts
       FROM (
         SELECT p.module as module,
                q.topic_or_part as topicOrPart,
                COUNT(*) as totalAttempts,
                SUM(p.is_correct) as correctAttempts
         FROM practice_attempts p
         JOIN questions q ON q.id = p.question_id
         WHERE p.module = 'toeic'
         GROUP BY p.module, q.topic_or_part

         UNION ALL

         SELECT es.module as module,
                json_extract(eq.question_snapshot_json, '$.topicOrPart') as topicOrPart,
                COUNT(*) as totalAttempts,
                SUM(COALESCE(eq.is_correct, 0)) as correctAttempts
         FROM exam_session_questions eq
         JOIN exam_sessions es ON es.id = eq.session_id
         WHERE es.status = 'completed'
           AND es.module = 'toeic'
           AND json_extract(eq.question_snapshot_json, '$.topicOrPart') IS NOT NULL
         GROUP BY es.module, json_extract(eq.question_snapshot_json, '$.topicOrPart')
       )
       GROUP BY module, topicOrPart
       ORDER BY module ASC, totalAttempts DESC`
    )
    .all() as Array<{
    module: ModuleType;
    topicOrPart: string;
    totalAttempts: number;
    correctAttempts: number;
  }>;

  const topicStats: TopicStat[] = topicStatsRaw.map((t) => ({
    ...t,
    accuracyPercent:
      t.totalAttempts > 0 ? Math.round((t.correctAttempts / t.totalAttempts) * 100) : 0,
  }));

  const practiceTotals = db
    .prepare(
      `SELECT module,
              COUNT(*) as total,
              SUM(is_correct) as correct
       FROM practice_attempts
       WHERE module = 'toeic'
       GROUP BY module`
    )
    .all() as Array<{ module: ModuleType; total: number; correct: number }>;

  return {
    daily,
    topicStats,
    practiceTotals,
  };
}
