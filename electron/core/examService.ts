import Database from 'better-sqlite3';
import crypto from 'node:crypto';
import { ExamMode, ModuleType, QuestionItem, QuestionOption } from './types';
import { getActiveQuestions } from './learningService';
import { recordMistake } from './practiceService';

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

export interface CustomExamConfig {
  questionCount: number;
  durationSeconds: number;
  topicsOrParts?: string[];
}

function shuffleArray<T>(items: T[]): T[] {
  const arr = [...items];
  for (let i = arr.length - 1; i > 0; i--) {
    const j = Math.floor(Math.random() * (i + 1));
    [arr[i], arr[j]] = [arr[j], arr[i]];
  }
  return arr;
}

function getActiveDatasetMeta(db: Database.Database, module: ModuleType): { id: string; version: string } {
  const row = db
    .prepare(
      `SELECT id, version FROM datasets WHERE module = ? AND status = 'active' ORDER BY import_date DESC LIMIT 1`
    )
    .get(module) as { id: string; version: string } | undefined;
  if (!row) {
    throw new Error(`Chưa có bộ dữ liệu nào đang kích hoạt cho phân hệ ${module.toUpperCase()}.`);
  }
  return row;
}

function getActiveRule(db: Database.Database, module: ModuleType): {
  id: string;
  version: string;
  config: Record<string, unknown>;
} {
  const row = db
    .prepare(
      `SELECT id, version, config_json FROM exam_rules WHERE module = ? AND is_active = 1 ORDER BY created_at DESC LIMIT 1`
    )
    .get(module) as { id: string; version: string; config_json: string } | undefined;
  if (!row) {
    throw new Error(`Chưa có quy chuẩn thi đang kích hoạt cho phân hệ ${module.toUpperCase()}.`);
  }
  return {
    id: row.id,
    version: row.version,
    config: JSON.parse(row.config_json) as Record<string, unknown>,
  };
}

function createSessionFromQuestions(
  db: Database.Database,
  params: {
    module: ModuleType;
    mode: ExamMode;
    datasetId: string;
    datasetVersion: string;
    examRuleId: string | null;
    examRuleVersion: string | null;
    config: Record<string, unknown>;
    durationSeconds: number;
    questions: QuestionItem[];
    toeicSectionDurationSeconds?: number;
  }
): ExamSessionView {
  const existing = db
    .prepare(`SELECT id FROM exam_sessions WHERE status = 'in_progress' AND module = 'toeic' LIMIT 1`)
    .get() as { id: string } | undefined;
  if (existing) {
    throw new Error('Hiện đang có một bài thi chưa hoàn thành. Vui lòng hoàn tất hoặc nộp bài trước.');
  }

  const now = Date.now();
  const sessionId = crypto.randomUUID();
  const expiresAt = now + params.durationSeconds * 1000;

  const isToeic = params.module === 'toeic';
  const hasListening = params.questions.some((q) =>
    ['part1', 'part2', 'part3', 'part4'].includes(q.topicOrPart)
  );
  const currentSection = isToeic ? (hasListening ? 'listening' : 'reading') : null;
  const sectionStartedAt = isToeic ? now : null;
  const sectionExpiresAt =
    isToeic && params.toeicSectionDurationSeconds
      ? now + params.toeicSectionDurationSeconds * 1000
      : isToeic
        ? expiresAt
        : null;

  const insertTx = db.transaction(() => {
    db.prepare(
      `INSERT INTO exam_sessions (
        id, module, mode, status, dataset_id, dataset_version, exam_rule_id, exam_rule_version,
        config_json, started_at, expires_at, current_section, section_started_at, section_expires_at,
        current_question_index
      ) VALUES (?, ?, ?, 'in_progress', ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, 0)`
    ).run(
      sessionId,
      params.module,
      params.mode,
      params.datasetId,
      params.datasetVersion,
      params.examRuleId,
      params.examRuleVersion,
      JSON.stringify(params.config),
      now,
      expiresAt,
      currentSection,
      sectionStartedAt,
      sectionExpiresAt
    );

    const insertQ = db.prepare(
      `INSERT INTO exam_session_questions (id, session_id, question_index, question_id, question_snapshot_json)
       VALUES (?, ?, ?, ?, ?)`
    );

    params.questions.forEach((q, idx) => {
      insertQ.run(crypto.randomUUID(), sessionId, idx, q.id, JSON.stringify(q));
    });
  });

  insertTx();
  const created = getExamDetail(db, sessionId);
  if (!created) {
    throw new Error('Không thể khởi tạo phiên thi.');
  }
  return created;
}

export function startOfficialExam(db: Database.Database, module: ModuleType): ExamSessionView {
  const dataset = getActiveDatasetMeta(db, module);
  const rule = getActiveRule(db, module);
  const allQuestions = getActiveQuestions(db, module);

  // TOEIC Official
  const listeningCfg = (rule.config.listening as { totalQuestions: number; durationSeconds: number }) ?? {
    totalQuestions: 100,
    durationSeconds: 45 * 60,
  };
  const readingCfg = (rule.config.reading as { totalQuestions: number; durationSeconds: number }) ?? {
    totalQuestions: 100,
    durationSeconds: 75 * 60,
  };

  const listeningQs = allQuestions.filter((q) =>
    ['part1', 'part2', 'part3', 'part4'].includes(q.topicOrPart)
  );
  const readingQs = allQuestions.filter((q) =>
    ['part5', 'part6', 'part7'].includes(q.topicOrPart)
  );

  if (listeningQs.length < listeningCfg.totalQuestions || readingQs.length < readingCfg.totalQuestions) {
    throw new Error(
      `Không đủ câu hỏi để tạo đề thi chuẩn TOEIC (cần ${listeningCfg.totalQuestions} Listening + ${readingCfg.totalQuestions} Reading, hiện có ${listeningQs.length} Listening + ${readingQs.length} Reading). Bạn có thể dùng Chế độ Tự chọn.`
    );
  }

  const chosen = [
    ...listeningQs.slice(0, listeningCfg.totalQuestions),
    ...readingQs.slice(0, readingCfg.totalQuestions),
  ];

  return createSessionFromQuestions(db, {
    module: 'toeic',
    mode: 'official',
    datasetId: dataset.id,
    datasetVersion: dataset.version,
    examRuleId: rule.id,
    examRuleVersion: rule.version,
    config: rule.config,
    durationSeconds: listeningCfg.durationSeconds + readingCfg.durationSeconds,
    toeicSectionDurationSeconds: listeningCfg.durationSeconds,
    questions: chosen,
  });
}

export function startCustomExam(
  db: Database.Database,
  module: ModuleType,
  customConfig: CustomExamConfig
): ExamSessionView {
  if (customConfig.questionCount <= 0 || customConfig.durationSeconds <= 0) {
    throw new Error('Số câu hỏi và thời gian làm bài phải lớn hơn 0.');
  }

  const dataset = getActiveDatasetMeta(db, module);
  const allQuestions = getActiveQuestions(db, module);
  const scoped =
    customConfig.topicsOrParts && customConfig.topicsOrParts.length > 0
      ? allQuestions.filter((q) => customConfig.topicsOrParts!.includes(q.topicOrPart))
      : allQuestions;

  if (scoped.length < customConfig.questionCount) {
    throw new Error(
      `Không đủ câu hỏi trong phạm vi đã chọn (yêu cầu ${customConfig.questionCount} câu, hiện có ${scoped.length} câu).`
    );
  }

  const chosen = shuffleArray(scoped).slice(0, customConfig.questionCount);
  if (module === 'toeic') {
    // Sắp xếp Listening trước Reading trong TOEIC
    const isListening = (part: string) => ['part1', 'part2', 'part3', 'part4'].includes(part);
    chosen.sort((a, b) => Number(isListening(b.topicOrPart)) - Number(isListening(a.topicOrPart)));
  }

  return createSessionFromQuestions(db, {
    module,
    mode: 'custom',
    datasetId: dataset.id,
    datasetVersion: dataset.version,
    examRuleId: null,
    examRuleVersion: null,
    config: {
      questionCount: customConfig.questionCount,
      durationSeconds: customConfig.durationSeconds,
      topicsOrParts: customConfig.topicsOrParts ?? [],
    },
    durationSeconds: customConfig.durationSeconds,
    questions: chosen,
  });
}

export function saveExamAnswer(
  db: Database.Database,
  sessionId: string,
  questionIndex: number,
  selectedKey: string
): void {
  const session = db
    .prepare('SELECT status, expires_at FROM exam_sessions WHERE id = ?')
    .get(sessionId) as { status: string; expires_at: number } | undefined;

  if (!session || session.status !== 'in_progress') {
    throw new Error('Phiên thi không còn hoạt động.');
  }

  db.prepare(
    `UPDATE exam_session_questions
     SET selected_key = ?, answered_at = ?
     WHERE session_id = ? AND question_index = ?`
  ).run(selectedKey, Date.now(), sessionId, questionIndex);

  db.prepare('UPDATE exam_sessions SET current_question_index = ? WHERE id = ?').run(
    questionIndex,
    sessionId
  );
}

export function toggleExamMarkReview(
  db: Database.Database,
  sessionId: string,
  questionIndex: number
): boolean {
  const row = db
    .prepare(
      `SELECT is_marked_review FROM exam_session_questions WHERE session_id = ? AND question_index = ?`
    )
    .get(sessionId, questionIndex) as { is_marked_review: number } | undefined;

  if (!row) {
    throw new Error('Không tìm thấy câu hỏi trong phiên thi.');
  }
  const next = row.is_marked_review === 1 ? 0 : 1;
  db.prepare(
    `UPDATE exam_session_questions SET is_marked_review = ? WHERE session_id = ? AND question_index = ?`
  ).run(next, sessionId, questionIndex);
  return next === 1;
}

export function advanceToeicSection(db: Database.Database, sessionId: string): ExamSessionView {
  const session = db
    .prepare('SELECT * FROM exam_sessions WHERE id = ?')
    .get(sessionId) as {
    id: string;
    module: ModuleType;
    status: string;
    current_section: string | null;
    expires_at: number;
    config_json: string;
  } | undefined;

  if (!session || session.status !== 'in_progress' || session.module !== 'toeic') {
    throw new Error('Không thể chuyển phần thi.');
  }

  const now = Date.now();
  const cfg = JSON.parse(session.config_json) as {
    reading?: { durationSeconds?: number };
  };
  const readingSeconds = cfg.reading?.durationSeconds;
  const sectionExpiresAt = readingSeconds
    ? Math.min(session.expires_at, now + readingSeconds * 1000)
    : session.expires_at;

  const firstReading = db
    .prepare(
      `SELECT question_index, question_snapshot_json FROM exam_session_questions
       WHERE session_id = ? ORDER BY question_index ASC`
    )
    .all(sessionId) as Array<{ question_index: number; question_snapshot_json: string }>;

  let firstReadingIdx = 0;
  for (const q of firstReading) {
    const snap = JSON.parse(q.question_snapshot_json) as QuestionItem;
    if (['part5', 'part6', 'part7'].includes(snap.topicOrPart)) {
      firstReadingIdx = q.question_index;
      break;
    }
  }

  db.prepare(
    `UPDATE exam_sessions
     SET current_section = 'reading',
         section_started_at = ?,
         section_expires_at = ?,
         current_question_index = ?
     WHERE id = ?`
  ).run(now, sectionExpiresAt, firstReadingIdx, sessionId);

  return getExamDetail(db, sessionId)!;
}

export function submitExam(db: Database.Database, sessionId: string): ExamSessionView {
  const session = db
    .prepare('SELECT * FROM exam_sessions WHERE id = ?')
    .get(sessionId) as {
    id: string;
    module: ModuleType;
    mode: ExamMode;
    status: string;
    dataset_id: string;
    config_json: string;
  } | undefined;

  if (!session) {
    throw new Error('Không tìm thấy phiên thi.');
  }
  if (session.status === 'completed') {
    return getExamDetail(db, sessionId)!;
  }

  const qRows = db
    .prepare(
      `SELECT id, question_id, question_snapshot_json, selected_key
       FROM exam_session_questions
       WHERE session_id = ?
       ORDER BY question_index ASC`
    )
    .all(sessionId) as Array<{
    id: string;
    question_id: string;
    question_snapshot_json: string;
    selected_key: string | null;
  }>;

  const now = Date.now();
  let rawScore = 0;
  let listeningRaw = 0;
  let readingRaw = 0;

  const tx = db.transaction(() => {
    const updateQ = db.prepare(
      `UPDATE exam_session_questions SET is_correct = ? WHERE id = ?`
    );

    for (const row of qRows) {
      const snap = JSON.parse(row.question_snapshot_json) as QuestionItem;
      const isCorrect = row.selected_key !== null && row.selected_key === snap.correctKey;
      updateQ.run(isCorrect ? 1 : 0, row.id);

      if (isCorrect) {
        rawScore += 1;
        if (session.module === 'toeic') {
          if (['part1', 'part2', 'part3', 'part4'].includes(snap.topicOrPart)) {
            listeningRaw += 1;
          } else {
            readingRaw += 1;
          }
        }
      } else {
        recordMistake(db, {
          questionId: row.question_id,
          module: session.module,
          topicOrPart: snap.topicOrPart,
          datasetId: session.dataset_id,
          timestamp: now,
        });
      }
    }

    let passed: number | null = null;
    let estimatedJson: string | null = null;

    if (session.module === 'toeic') {
      const scoreTable = db
        .prepare(
          `SELECT source, listening_map_json, reading_map_json
           FROM toeic_score_tables WHERE is_active = 1 LIMIT 1`
        )
        .get() as
        | { source: string; listening_map_json: string; reading_map_json: string }
        | undefined;

      if (scoreTable) {
        const lMap = JSON.parse(scoreTable.listening_map_json) as Record<string, number>;
        const rMap = JSON.parse(scoreTable.reading_map_json) as Record<string, number>;
        const lEst = lMap[String(listeningRaw)];
        const rEst = rMap[String(readingRaw)];
        if (typeof lEst === 'number' && typeof rEst === 'number') {
          estimatedJson = JSON.stringify({
            listening: lEst,
            reading: rEst,
            total: lEst + rEst,
            source: scoreTable.source,
          });
        }
      }
    }

    db.prepare(
      `UPDATE exam_sessions
       SET status = 'completed',
           completed_at = ?,
           raw_score = ?,
           listening_raw_score = ?,
           reading_raw_score = ?,
           estimated_score_json = ?,
           passed = ?
       WHERE id = ?`
    ).run(
      now,
      rawScore,
      session.module === 'toeic' ? listeningRaw : null,
      session.module === 'toeic' ? readingRaw : null,
      estimatedJson,
      passed,
      sessionId
    );
  });

  tx();
  return getExamDetail(db, sessionId)!;
}

export function getActiveExamSession(db: Database.Database): {
  activeSession: ExamSessionView | null;
  autoSubmittedSession: ExamSessionView | null;
} {
  const row = db
    .prepare(`SELECT id, expires_at FROM exam_sessions WHERE status = 'in_progress' AND module = 'toeic' LIMIT 1`)
    .get() as { id: string; expires_at: number } | undefined;

  if (!row) {
    return { activeSession: null, autoSubmittedSession: null };
  }

  if (Date.now() >= row.expires_at) {
    const submitted = submitExam(db, row.id);
    return { activeSession: null, autoSubmittedSession: submitted };
  }

  return { activeSession: getExamDetail(db, row.id), autoSubmittedSession: null };
}

export function getExamDetail(db: Database.Database, sessionId: string): ExamSessionView | null {
  const s = db.prepare("SELECT * FROM exam_sessions WHERE id = ? AND module = 'toeic'").get(sessionId) as
    | {
        id: string;
        module: ModuleType;
        mode: ExamMode;
        status: 'in_progress' | 'completed';
        dataset_id: string;
        dataset_version: string;
        exam_rule_id: string | null;
        exam_rule_version: string | null;
        config_json: string;
        started_at: number;
        expires_at: number;
        current_section: 'listening' | 'reading' | null;
        section_started_at: number | null;
        section_expires_at: number | null;
        current_question_index: number;
        completed_at: number | null;
        raw_score: number | null;
        listening_raw_score: number | null;
        reading_raw_score: number | null;
        estimated_score_json: string | null;
        passed: number | null;
      }
    | undefined;

  if (!s) return null;

  const qRows = db
    .prepare(
      `SELECT id, question_index, question_id, question_snapshot_json,
              selected_key, is_marked_review, is_correct, answered_at
       FROM exam_session_questions
       WHERE session_id = ?
       ORDER BY question_index ASC`
    )
    .all(sessionId) as Array<{
    id: string;
    question_index: number;
    question_id: string;
    question_snapshot_json: string;
    selected_key: string | null;
    is_marked_review: number;
    is_correct: number | null;
    answered_at: number | null;
  }>;

  const questions: ExamSessionQuestion[] = qRows.map((q) => {
    const snap = JSON.parse(q.question_snapshot_json) as QuestionItem & {
      options: QuestionOption[];
    };
    return {
      id: q.id,
      questionIndex: q.question_index,
      questionId: q.question_id,
      snapshot: snap,
      selectedKey: q.selected_key,
      isMarkedReview: q.is_marked_review === 1,
      isCorrect: q.is_correct === null ? null : q.is_correct === 1,
      answeredAt: q.answered_at,
    };
  });

  return {
    id: s.id,
    module: s.module,
    mode: s.mode,
    status: s.status,
    datasetId: s.dataset_id,
    datasetVersion: s.dataset_version,
    examRuleId: s.exam_rule_id,
    examRuleVersion: s.exam_rule_version,
    config: JSON.parse(s.config_json) as Record<string, unknown>,
    startedAt: s.started_at,
    expiresAt: s.expires_at,
    currentSection: s.current_section,
    sectionStartedAt: s.section_started_at,
    sectionExpiresAt: s.section_expires_at,
    currentQuestionIndex: s.current_question_index,
    completedAt: s.completed_at,
    rawScore: s.raw_score,
    listeningRawScore: s.listening_raw_score,
    readingRawScore: s.reading_raw_score,
    estimatedScore: s.estimated_score_json
      ? (JSON.parse(s.estimated_score_json) as ExamSessionView['estimatedScore'])
      : null,
    passed: s.passed === null ? null : s.passed === 1,
    questions,
  };
}

export function getExamHistory(db: Database.Database, _module?: ModuleType) {
  const where = "WHERE status = 'completed' AND module = 'toeic'";
  const params: unknown[] = [];
  return db
    .prepare(
      `SELECT id, module, mode, dataset_version as datasetVersion, exam_rule_version as examRuleVersion,
              started_at as startedAt, completed_at as completedAt,
              raw_score as rawScore, listening_raw_score as listeningRawScore,
              reading_raw_score as readingRawScore, estimated_score_json as estimatedScoreJson,
              passed,
              (SELECT COUNT(*) FROM exam_session_questions eq WHERE eq.session_id = exam_sessions.id) as totalQuestions
       FROM exam_sessions
       ${where}
       ORDER BY completed_at DESC
       LIMIT 100`
    )
    .all(...params);
}

const TOEIC_SET_THEMES: Record<string, string> = {
  '01': 'Kinh doanh & Vận hành (Chuẩn ETS)',
  '02': 'Nhân sự, Công nghệ & Sản xuất (Chuẩn ETS)',
  '03': 'Tài chính, Marketing & Du lịch (Chuẩn ETS)',
  '04': 'Du lịch & Khách sạn',
  '05': 'Vận chuyển & Kho vận',
  '06': 'Công nghệ & Bảo trì IT',
  '07': 'Marketing & Bán hàng',
  '08': 'Sản xuất & An toàn',
  '09': 'Y tế & Phúc lợi',
  '10': 'Hội nghị & Đối tác',
};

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

const TOEIC_BANK_SUPPORTED_PARTS = new Set(['part5', 'part6', 'part7']);

export function listToeicTestSets(db: Database.Database): ToeicTestSetSummary[] {
  const readingQs = getActiveQuestions(db, 'toeic').filter((q) =>
    TOEIC_BANK_SUPPORTED_PARTS.has(q.topicOrPart)
  );
  const rsetMap = new Map<string, QuestionItem[]>();
  const legacySetMap = new Map<string, QuestionItem[]>();

  for (const q of readingQs) {
    const rsetMatch = q.id.match(/^q-toeic-rset(\d{2})-/);
    if (rsetMatch) {
      const code = rsetMatch[1];
      const list = rsetMap.get(code) ?? [];
      list.push(q);
      rsetMap.set(code, list);
      continue;
    }
    const legacyMatch = q.id.match(/^q-toeic-set(\d{2})-/);
    if (legacyMatch) {
      const code = legacyMatch[1];
      const list = legacySetMap.get(code) ?? [];
      list.push(q);
      legacySetMap.set(code, list);
    }
  }

  const setMap = rsetMap.size > 0 ? rsetMap : legacySetMap;

  const completedRows = db
    .prepare(
      `SELECT id, config_json, raw_score, completed_at,
              (SELECT COUNT(*) FROM exam_session_questions eq WHERE eq.session_id = exam_sessions.id) as total_questions
       FROM exam_sessions
       WHERE module = 'toeic' AND status = 'completed'
       ORDER BY completed_at DESC`
    )
    .all() as Array<{
    id: string;
    config_json: string;
    raw_score: number | null;
    completed_at: number | null;
    total_questions: number;
  }>;

  const latestBySet = new Map<string, ToeicTestSetSummary['lastAttempt']>();
  for (const row of completedRows) {
    try {
      const cfg = JSON.parse(row.config_json) as { testSetCode?: string };
      if (cfg.testSetCode && !latestBySet.has(cfg.testSetCode)) {
        latestBySet.set(cfg.testSetCode, {
          sessionId: row.id,
          rawScore: row.raw_score ?? 0,
          totalQuestions: row.total_questions,
          completedAt: row.completed_at ?? 0,
        });
      }
    } catch {
      // Bỏ qua config không hợp lệ
    }
  }

  return Array.from(setMap.entries())
    .sort(([a], [b]) => a.localeCompare(b))
    .map(([code, qs]) => {
      const part5Count = qs.filter((q) => q.topicOrPart === 'part5').length;
      const part6Count = qs.filter((q) => q.topicOrPart === 'part6').length;
      const part7Count = qs.filter((q) => q.topicOrPart === 'part7').length;
      return {
        setCode: code,
        title: `Đề ${code} — ${TOEIC_SET_THEMES[code] ?? 'Reading Part 5–7'}`,
        questionCount: qs.length,
        listeningCount: 0,
        readingCount: qs.length,
        part5Count,
        part6Count,
        part7Count,
        durationSeconds: Math.max(10, qs.length) * 45,
        lastAttempt: latestBySet.get(code) ?? null,
      };
    });
}

export function startToeicSetExam(db: Database.Database, setCode: string): ExamSessionView {
  const dataset = getActiveDatasetMeta(db, 'toeic');
  const readingQs = getActiveQuestions(db, 'toeic').filter((q) =>
    TOEIC_BANK_SUPPORTED_PARTS.has(q.topicOrPart)
  );
  const sortReadingQuestions = (items: QuestionItem[]) =>
    items.sort((a, b) => {
      const partOrder = (p: string) => {
        const idx = ['part5', 'part6', 'part7'].indexOf(p);
        return idx === -1 ? 99 : idx;
      };
      return (
        partOrder(a.topicOrPart) - partOrder(b.topicOrPart) ||
        (a.passageId ?? '').localeCompare(b.passageId ?? '') ||
        (a.orderInPassage ?? 0) - (b.orderInPassage ?? 0) ||
        a.id.localeCompare(b.id)
      );
    });

  const rsetQuestions = sortReadingQuestions(
    readingQs.filter((q) => q.id.startsWith(`q-toeic-rset${setCode}-`))
  );
  const setQuestions =
    rsetQuestions.length > 0
      ? rsetQuestions
      : sortReadingQuestions(readingQs.filter((q) => q.id.startsWith(`q-toeic-set${setCode}-`)));

  if (setQuestions.length === 0) {
    throw new Error(`Không tìm thấy câu hỏi Part 5–7 cho Đề ${setCode}.`);
  }

  const durationSeconds = Math.max(10, setQuestions.length) * 45;

  return createSessionFromQuestions(db, {
    module: 'toeic',
    mode: 'custom',
    datasetId: dataset.id,
    datasetVersion: dataset.version,
    examRuleId: null,
    examRuleVersion: null,
    config: {
      testSetCode: setCode,
      supportedParts: ['part5', 'part6', 'part7'],
      questionCount: setQuestions.length,
      durationSeconds,
    },
    durationSeconds,
    questions: setQuestions,
  });
}
