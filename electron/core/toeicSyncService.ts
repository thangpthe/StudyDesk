import Database from 'better-sqlite3';
import crypto from 'node:crypto';
import fs from 'node:fs';
import path from 'node:path';
import vm from 'node:vm';
import { app } from 'electron';
import { activateDataset, listDatasets, DatasetInfo } from './dataManagerService';

export const TOEIC_QUESTION_OCEAN_URL =
  'https://raw.githubusercontent.com/kdeppaei/toeic-question-ocean/main/question-bank.js';
export const TOEIC_QUESTION_OCEAN_PART1_URL =
  'https://raw.githubusercontent.com/kdeppaei/toeic-question-ocean/main/question-bank-v31.js';
const TOEIC_VERSION_URLS = [
  ...Array.from({ length: 20 }, (_, index) => `https://raw.githubusercontent.com/kdeppaei/toeic-question-ocean/main/question-bank-v${index + 15}.js`),
  ...Array.from({ length: 8 }, (_, index) => `https://raw.githubusercontent.com/kdeppaei/toeic-question-ocean/main/question-bank-v${index + 40}.js`),
  'https://raw.githubusercontent.com/kdeppaei/toeic-question-ocean/main/question-bank-v50.js',
  'https://raw.githubusercontent.com/kdeppaei/toeic-question-ocean/main/question-bank-v210.js',
];
const TOEIC_SOURCE = 'github.com/kdeppaei/toeic-question-ocean';
const IMPORTER_VERSION = '3';

interface OceanQuestion {
  id?: string;
  part?: string | number;
  prompt?: string;
  choices?: string[];
  answer?: number | string;
  explanation?: string;
  translation?: string;
  audioText?: string;
  image?: string;
  groupId?: string;
}

export interface ToeicSyncResult {
  skipped: boolean;
  imported: number;
  dataset: DatasetInfo | null;
  error?: string;
}

function parseQuestionBank(source: string): OceanQuestion[] {
  const start = source.indexOf('window.BUILTIN_BANK');
  const arrayStart = source.indexOf('[', start);
  const arrayEnd = source.lastIndexOf(']');
  if (start < 0 || arrayStart < 0 || arrayEnd < arrayStart) {
    throw new Error('Không tìm thấy biến BUILTIN_BANK trong nguồn TOEIC Question Ocean.');
  }
  const parsed = JSON.parse(source.slice(arrayStart, arrayEnd + 1)) as unknown;
  if (!Array.isArray(parsed)) throw new Error('Dữ liệu TOEIC Question Ocean không hợp lệ.');
  return parsed as OceanQuestion[];
}

function parseVersionBank(source: string): OceanQuestion[] {
  if (!source.includes('window.BUILTIN_BANK')) return [];
  const sandbox = { window: { BUILTIN_BANK: [] as OceanQuestion[] } };
  vm.runInNewContext(source, sandbox, { timeout: 1000 });
  return sandbox.window.BUILTIN_BANK;
}

function correctKey(answer: OceanQuestion['answer']): string | null {
  if (typeof answer === 'number' && answer >= 0 && answer <= 3) return String.fromCharCode(65 + answer);
  if (typeof answer === 'string' && /^[A-D]$/i.test(answer.trim())) return answer.trim().toUpperCase();
  return null;
}

async function downloadQuestionImage(question: OceanQuestion, fetcher: typeof fetch): Promise<string | null> {
  if (!question.image || !app?.getPath) return null;
  const imageUrl = new URL(question.image, 'https://raw.githubusercontent.com/kdeppaei/toeic-question-ocean/main/').toString();
  const response = await fetcher(imageUrl);
  if (!response.ok) return null;
  const bytes = Buffer.from(await response.arrayBuffer());
  const fileName = path.basename(question.image);
  const destination = path.join(app.getPath('userData'), 'media', 'toeic', fileName);
  fs.mkdirSync(path.dirname(destination), { recursive: true });
  fs.writeFileSync(destination, bytes);
  return `toeic/${fileName}`;
}

export async function syncToeicQuestionOcean(
  db: Database.Database,
  fetcher: typeof fetch = fetch
): Promise<ToeicSyncResult> {
  const urls = [TOEIC_QUESTION_OCEAN_URL, ...TOEIC_VERSION_URLS];
  const responses = await Promise.all(urls.map((url) => fetcher(url)));
  const response = responses[0];
  const versionResponses = responses.slice(1);
  if (!response.ok) throw new Error(`Không thể tải ngân hàng TOEIC (HTTP ${response.status}).`);
  const sourceText = await response.text();
  const versionTexts = await Promise.all(versionResponses.map((item) => item.ok ? item.text() : Promise.resolve('')));
  const version = crypto.createHash('sha256').update(`${IMPORTER_VERSION}:${sourceText}:${versionTexts.join('\n')}`).digest('hex').slice(0, 16);
  const existing = listDatasets(db).find((dataset) => dataset.source === TOEIC_SOURCE && dataset.version === version);
  if (existing) return { skipped: true, imported: 0, dataset: existing };

  const questions = [...parseQuestionBank(sourceText), ...versionTexts.flatMap(parseVersionBank)]
    .filter((question, index, all) => all.findIndex((candidate) => candidate.id === question.id) === index)
    .filter((question) => {
    return Boolean(question.id && question.prompt && Array.isArray(question.choices) && question.choices.length >= 3 && correctKey(question.answer));
  });
  if (questions.length === 0) throw new Error('Ngân hàng TOEIC không có câu hỏi hợp lệ.');
  const questionsWithMedia = await Promise.all(questions.map(async (question) => ({
    question,
    imagePath: await downloadQuestionImage(question, fetcher),
  })));

  const datasetId = `ds-toeic-ocean-${version}`;
  const now = Date.now();
  const tx = db.transaction(() => {
    db.prepare(
      `INSERT INTO datasets (id, name, module, source, version, publication_date, import_date, license_info, format_version, status, is_sample)
       VALUES (?, ?, 'toeic', ?, ?, ?, ?, ?, '1.0', 'draft', 0)`
    ).run(datasetId, `TOEIC Question Ocean (${questions.length} câu)`, TOEIC_SOURCE, version, null, now, 'MIT repository; kiểm tra quyền sử dụng nội dung và media trước khi phát hành');

    const insert = db.prepare(
      `INSERT INTO questions (id, dataset_id, module, topic_or_part, question_text, options_json, correct_key, explanation, is_critical, image_path, audio_path, listening_group_id, listening_transcript)
       VALUES (?, ?, 'toeic', ?, ?, ?, ?, ?, 0, ?, NULL, ?, ?)`
    );
    for (const { question, imagePath } of questionsWithMedia) {
      const key = correctKey(question.answer)!;
      const explanation = [question.explanation, question.translation].filter(Boolean).join('\n');
      const part = `part${String(question.part).replace(/^part/i, '')}`;
      insert.run(
        `q-ocean-${version}-${question.id}`,
        datasetId,
        part,
        part === 'part2' && question.audioText ? question.audioText : question.prompt,
        JSON.stringify(question.choices!.slice(0, 4).map((text, index) => ({ key: String.fromCharCode(65 + index), text }))),
        key,
        explanation,
        imagePath,
        ['part3', 'part4'].includes(part) ? (question.groupId ?? null) : null,
        ['part3', 'part4'].includes(part) ? (question.audioText ?? null) : null
      );
    }
  });
  tx();
  try {
    activateDataset(db, datasetId);
  } catch {
    // Keep the downloaded version as draft when an exam is currently running.
  }
  return { skipped: false, imported: questions.length, dataset: listDatasets(db).find((dataset) => dataset.id === datasetId) ?? null };
}
