import Database from 'better-sqlite3';
import crypto from 'node:crypto';
import fs from 'node:fs';
import path from 'node:path';
import zlib from 'node:zlib';
import { app } from 'electron';
import { ModuleType } from './types';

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

export interface ImportMetadataInput {
  name: string;
  module: ModuleType;
  source: string;
  version: string;
  publicationDate?: string;
  licenseInfo: string;
}

const EXCLUDED_EXTS = new Set(['.pdf', '.json']);
const IMAGE_EXTS = new Set(['.png', '.jpg', '.jpeg', '.webp', '.gif', '.svg']);
const AUDIO_EXTS = new Set(['.mp3']);

export function assertAllowedExtension(filePath: string, expected: 'csv' | 'doc' | 'media'): void {
  const ext = path.extname(filePath).toLowerCase();
  if (EXCLUDED_EXTS.has(ext)) {
    throw new Error(`Định dạng ${ext.toUpperCase()} không được hỗ trợ theo quy định của StudyDesk.`);
  }
  if (expected === 'csv' && ext !== '.csv') {
    throw new Error('Chỉ hỗ trợ nhập tệp định dạng .csv cho dữ liệu câu hỏi có cấu trúc.');
  }
  if (expected === 'doc' && ext !== '.docx' && ext !== '.doc') {
    throw new Error('Chỉ hỗ trợ nhập tệp định dạng .doc hoặc .docx cho tài liệu học tập.');
  }
  if (expected === 'media' && !IMAGE_EXTS.has(ext) && !AUDIO_EXTS.has(ext)) {
    throw new Error('Chỉ hỗ trợ tệp âm thanh .mp3 và hình ảnh (.png, .jpg, .jpeg, .webp, .gif, .svg).');
  }
}

/**
 * Trình đọc CSV RFC-4180 đơn giản hỗ trợ dấu ngoặc kép và xuống dòng trong ô.
 */
export function parseCsvContent(content: string): string[][] {
  const rows: string[][] = [];
  let row: string[] = [];
  let cell = '';
  let inQuotes = false;

  const clean = content.replace(/^\uFEFF/, '');
  for (let i = 0; i < clean.length; i++) {
    const ch = clean[i];
    const next = clean[i + 1];

    if (inQuotes) {
      if (ch === '"' && next === '"') {
        cell += '"';
        i++;
      } else if (ch === '"') {
        inQuotes = false;
      } else {
        cell += ch;
      }
    } else if (ch === '"') {
      inQuotes = true;
    } else if (ch === ',') {
      row.push(cell.trim());
      cell = '';
    } else if (ch === '\r' && next === '\n') {
      row.push(cell.trim());
      if (row.some((c) => c.length > 0)) rows.push(row);
      row = [];
      cell = '';
      i++;
    } else if (ch === '\n' || ch === '\r') {
      row.push(cell.trim());
      if (row.some((c) => c.length > 0)) rows.push(row);
      row = [];
      cell = '';
    } else {
      cell += ch;
    }
  }

  if (cell.length > 0 || row.length > 0) {
    row.push(cell.trim());
    if (row.some((c) => c.length > 0)) rows.push(row);
  }

  return rows;
}

/**
 * Đọc nội dung văn bản thuần từ tệp .docx (ZIP chứa word/document.xml) không cần thư viện ngoài.
 */
export function extractTextFromDocxBuffer(buf: Buffer): string {
  // Tìm chữ ký Local File Header PK\x03\x04 để giải nén word/document.xml
  let offset = 0;
  while (offset + 30 < buf.length) {
    if (buf.readUInt32LE(offset) !== 0x04034b50) {
      break;
    }
    const compression = buf.readUInt16LE(offset + 8);
    const compressedSize = buf.readUInt32LE(offset + 18);
    const nameLen = buf.readUInt16LE(offset + 26);
    const extraLen = buf.readUInt16LE(offset + 28);
    const nameStart = offset + 30;
    const fileName = buf.subarray(nameStart, nameStart + nameLen).toString('utf-8');
    const dataStart = nameStart + nameLen + extraLen;
    const dataEnd = dataStart + compressedSize;

    if (fileName === 'word/document.xml') {
      const rawData = buf.subarray(dataStart, dataEnd);
      const xmlBuf = compression === 8 ? zlib.inflateRawSync(rawData) : rawData;
      const xml = xmlBuf.toString('utf-8');
      return xml
        .replace(/<\/w:p>/g, '\n')
        .replace(/<w:tab\/>/g, '\t')
        .replace(/<[^>]+>/g, '')
        .replace(/&amp;/g, '&')
        .replace(/&lt;/g, '<')
        .replace(/&gt;/g, '>')
        .replace(/&quot;/g, '"')
        .replace(/\n{3,}/g, '\n\n')
        .trim();
    }

    if (compressedSize === 0 && (buf.readUInt16LE(offset + 6) & 0x08) !== 0) {
      // Nếu có data descriptor thì dừng tìm tuyến tính
      break;
    }
    offset = dataEnd;
  }

  throw new Error('Không thể đọc cấu trúc word/document.xml từ tệp DOCX.');
}

function readDocxEntries(buf: Buffer): Map<string, Buffer> {
  const entries = new Map<string, Buffer>();
  const eocdSignature = 0x06054b50;
  let eocd = -1;
  for (let i = buf.length - 22; i >= Math.max(0, buf.length - 0xffff - 22); i--) {
    if (buf.readUInt32LE(i) === eocdSignature) {
      eocd = i;
      break;
    }
  }

  // The central directory contains the real sizes and local-header offsets,
  // even when local entries use a data descriptor (general-purpose bit 3).
  if (eocd >= 0) {
    const entryCount = buf.readUInt16LE(eocd + 10);
    const centralOffset = buf.readUInt32LE(eocd + 16);
    let central = centralOffset;
    for (let i = 0; i < entryCount; i++) {
      if (buf.readUInt32LE(central) !== 0x02014b50) break;
      const compression = buf.readUInt16LE(central + 10);
      const compressedSize = buf.readUInt32LE(central + 20);
      const nameLen = buf.readUInt16LE(central + 28);
      const extraLen = buf.readUInt16LE(central + 30);
      const commentLen = buf.readUInt16LE(central + 32);
      const localOffset = buf.readUInt32LE(central + 42);
      const name = buf.subarray(central + 46, central + 46 + nameLen).toString('utf8');
      const localNameLen = buf.readUInt16LE(localOffset + 26);
      const localExtraLen = buf.readUInt16LE(localOffset + 28);
      const dataStart = localOffset + 30 + localNameLen + localExtraLen;
      const raw = buf.subarray(dataStart, dataStart + compressedSize);
      entries.set(name, compression === 8 ? zlib.inflateRawSync(raw) : raw);
      central += 46 + nameLen + extraLen + commentLen;
    }
    return entries;
  }

  let offset = 0;
  while (offset + 30 <= buf.length && buf.readUInt32LE(offset) === 0x04034b50) {
    const flags = buf.readUInt16LE(offset + 6);
    const compression = buf.readUInt16LE(offset + 8);
    const compressedSize = buf.readUInt32LE(offset + 18);
    const nameLen = buf.readUInt16LE(offset + 26);
    const extraLen = buf.readUInt16LE(offset + 28);
    if ((flags & 0x08) !== 0) throw new Error('Không thể đọc kích thước tệp DOCX. Vui lòng lưu lại tệp bằng Word hoặc LibreOffice.');
    const nameStart = offset + 30;
    const name = buf.subarray(nameStart, nameStart + nameLen).toString('utf8');
    const dataStart = nameStart + nameLen + extraLen;
    const raw = buf.subarray(dataStart, dataStart + compressedSize);
    entries.set(name, compression === 8 ? zlib.inflateRawSync(raw) : raw);
    offset = dataStart + compressedSize;
  }
  return entries;
}

function decodeXmlText(value: string): string {
  return value
    .replace(/<[^>]+>/g, '')
    .replace(/&amp;/g, '&')
    .replace(/&lt;/g, '<')
    .replace(/&gt;/g, '>')
    .replace(/&quot;/g, '"')
    .replace(/&#39;/g, "'")
    .replace(/\s+/g, ' ')
    .trim();
}

function docxText(xml: string): string {
  return decodeXmlText([...xml.matchAll(/<w:t[^>]*>([\s\S]*?)<\/w:t>/g)].map((m) => m[1]).join(' '));
}

function saveDocxImage(filePath: string, module: ModuleType, imageName: string, data: Buffer): string {
  const safeName = path.basename(imageName);
  const root = app?.isReady?.()
    ? path.join(app.getPath('userData'), 'media')
    : path.join(path.dirname(filePath), '.studydesk-media');
  const destination = path.join(root, module, safeName);
  fs.mkdirSync(path.dirname(destination), { recursive: true });
  fs.writeFileSync(destination, data);
  return `${module}/${safeName}`;
}

function createDataset(db: Database.Database, meta: ImportMetadataInput): string {
  const datasetId = `ds-${meta.module}-${crypto.randomUUID().slice(0, 8)}`;
  db.prepare(
    `INSERT INTO datasets (id, name, module, source, version, publication_date, import_date, license_info, format_version, status, is_sample)
     VALUES (?, ?, ?, ?, ?, ?, ?, ?, '1.0', 'draft', 0)`
  ).run(datasetId, meta.name, meta.module, meta.source, meta.version, meta.publicationDate ?? null, Date.now(), meta.licenseInfo);
  return datasetId;
}

export function importDocxDataset(
  db: Database.Database,
  filePath: string,
  meta: ImportMetadataInput
): DatasetInfo {
  assertAllowedExtension(filePath, 'doc');
  if (path.extname(filePath).toLowerCase() !== '.docx') {
    throw new Error('Định dạng .doc cũ chưa thể đọc trực tiếp. Vui lòng chuyển sang .docx.');
  }
  const entries = readDocxEntries(fs.readFileSync(filePath));
  const documentXml = entries.get('word/document.xml')?.toString('utf8');
  if (!documentXml) throw new Error('Không thể đọc nội dung DOCX.');

  const datasetId = createDataset(db, meta);
  const relsXml = entries.get('word/_rels/document.xml.rels')?.toString('utf8') ?? '';
  const relations = new Map<string, string>();
  for (const match of relsXml.matchAll(/<Relationship[^>]+Id="([^"]+)"[^>]+Target="([^"]+)"/g)) {
    const target = match[2].replace(/^\.\.\//, 'word/');
    relations.set(match[1], target.startsWith('word/') ? target : `word/${target}`);
  }

  const rows = [...documentXml.matchAll(/<w:tr[\s\S]*?<\/w:tr>/g)].map((m) => m[0]);
  const insertQuestion = db.prepare(
    `INSERT INTO questions (id, dataset_id, module, topic_or_part, question_text, options_json, correct_key, explanation, is_critical, image_path, audio_path)
     VALUES (?, ?, ?, ?, ?, ?, ?, ?, 0, ?, NULL)`
  );
  let questionCount = 0;
  const tx = db.transaction(() => {
    for (const row of rows) {
      const cells = [...row.matchAll(/<w:tc[\s\S]*?<\/w:tc>/g)].map((m) => m[0]);
      if (cells.length < 7) continue;
      const values = cells.slice(0, 8).map(docxText);
      const [topic, questionText, a, b, c, d, correctKey, explanation = ''] = values;
      const normalizedKey = correctKey.toUpperCase().replace(/[^A-D]/g, '').slice(0, 1);
      const options = [a, b, c, d].map((text, index) => ({ key: String.fromCharCode(65 + index), text })).filter((option) => option.text);
      if (!topic || !questionText || options.length < 2 || !options.some((option) => option.key === normalizedKey)) continue;
      let imagePath: string | null = null;
      const imageMatch = row.match(/r:embed="([^"]+)"/);
      if (imageMatch) {
        const target = relations.get(imageMatch[1]);
        const imageEntry = target ? entries.get(target) : undefined;
        if (target && imageEntry) imagePath = saveDocxImage(filePath, meta.module, path.basename(target), imageEntry);
      }
      insertQuestion.run(`q-${crypto.randomUUID().slice(0, 10)}`, datasetId, meta.module, topic, questionText, JSON.stringify(options), normalizedKey, explanation, imagePath);
      questionCount++;
    }
    if (questionCount === 0) {
      const text = decodeXmlText(documentXml);
      if (!text) throw new Error('Không trích xuất được nội dung văn bản từ DOCX.');
      db.prepare(`INSERT INTO learning_materials (id, dataset_id, module, topic_or_part, title, content_text, sort_order) VALUES (?, ?, ?, ?, ?, ?, 1)`)
        .run(`mat-${crypto.randomUUID().slice(0, 8)}`, datasetId, meta.module, 'general', meta.name, text);
    }
  });
  tx();
  return listDatasets(db).find((dataset) => dataset.id === datasetId)!;
}

export function getCsvTemplateText(): string {
  return [
    'topic_or_part,question_text,option_a,option_b,option_c,option_d,correct_key,explanation,is_critical,image_file,audio_file',
    'regulations,"Người lái xe mô tô có phải đội mũ bảo hiểm không?","Chỉ khi đi xa","Bắt buộc đội và cài quai đúng quy cách","Không bắt buộc","",B,"Luôn phải đội mũ bảo hiểm đạt chuẩn.",0,,',
    'part5,"All staff must _______ the report before Friday.","submit","submission","submitting","submitted",A,"Sau must dùng động từ nguyên mẫu.",0,,',
  ].join('\n');
}

export function importCsvDataset(
  db: Database.Database,
  filePath: string,
  meta: ImportMetadataInput
): DatasetInfo {
  assertAllowedExtension(filePath, 'csv');
  const content = fs.readFileSync(filePath, 'utf-8');
  const rows = parseCsvContent(content);
  if (rows.length < 2) {
    throw new Error('Tệp CSV không có dữ liệu câu hỏi (cần dòng tiêu đề và ít nhất 1 dòng dữ liệu).');
  }

  const headers = rows[0].map((h) => h.toLowerCase());
  const idx = (name: string) => headers.indexOf(name);

  for (const required of ['topic_or_part', 'question_text', 'option_a', 'option_b', 'correct_key']) {
    if (idx(required) === -1) {
      throw new Error(`Tệp CSV thiếu cột bắt buộc: "${required}".`);
    }
  }

  const datasetId = `ds-${meta.module}-${crypto.randomUUID().slice(0, 8)}`;
  const now = Date.now();

  const tx = db.transaction(() => {
    db.prepare(
      `INSERT INTO datasets (id, name, module, source, version, publication_date, import_date, license_info, format_version, status, is_sample)
       VALUES (?, ?, ?, ?, ?, ?, ?, ?, '1.0', 'draft', 0)`
    ).run(
      datasetId,
      meta.name,
      meta.module,
      meta.source,
      meta.version,
      meta.publicationDate ?? null,
      now,
      meta.licenseInfo
    );

    const insertQ = db.prepare(
      `INSERT INTO questions (
        id, dataset_id, module, topic_or_part, question_text, options_json,
        correct_key, explanation, is_critical, image_path, audio_path
      ) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)`
    );

    for (let r = 1; r < rows.length; r++) {
      const cols = rows[r];
      const topic = cols[idx('topic_or_part')] || '';
      const qText = cols[idx('question_text')] || '';
      if (!topic || !qText) {
        throw new Error(`Dòng ${r + 1}: Thiếu topic_or_part hoặc question_text.`);
      }

      const options = [
        { key: 'A', text: cols[idx('option_a')] || '' },
        { key: 'B', text: cols[idx('option_b')] || '' },
        { key: 'C', text: idx('option_c') >= 0 ? cols[idx('option_c')] || '' : '' },
        { key: 'D', text: idx('option_d') >= 0 ? cols[idx('option_d')] || '' : '' },
      ].filter((o) => o.text.length > 0);

      const correctKey = (cols[idx('correct_key')] || '').toUpperCase();
      if (!options.some((o) => o.key === correctKey)) {
        throw new Error(`Dòng ${r + 1}: Đáp án đúng "${correctKey}" không khớp với các lựa chọn.`);
      }

      const explanation = idx('explanation') >= 0 ? cols[idx('explanation')] || '' : '';
      const isCritical =
        idx('is_critical') >= 0 && ['1', 'true', 'yes'].includes((cols[idx('is_critical')] || '').toLowerCase())
          ? 1
          : 0;
      const imagePath = idx('image_file') >= 0 && cols[idx('image_file')] ? cols[idx('image_file')] : null;
      const audioPath = idx('audio_file') >= 0 && cols[idx('audio_file')] ? cols[idx('audio_file')] : null;

      insertQ.run(
        `q-${crypto.randomUUID().slice(0, 10)}`,
        datasetId,
        meta.module,
        topic,
        qText,
        JSON.stringify(options),
        correctKey,
        explanation,
        isCritical,
        imagePath,
        audioPath
      );
    }
  });

  tx();
  return listDatasets(db).find((d) => d.id === datasetId)!;
}

export function importDocxMaterial(
  db: Database.Database,
  filePath: string,
  meta: ImportMetadataInput & { topicOrPart: string; title: string }
): DatasetInfo {
  assertAllowedExtension(filePath, 'doc');
  const ext = path.extname(filePath).toLowerCase();
  const buf = fs.readFileSync(filePath);
  let text = '';
  if (ext === '.docx') {
    text = extractTextFromDocxBuffer(buf);
  } else {
    throw new Error('Định dạng .doc cũ chưa được hỗ trợ trích xuất trực tiếp. Vui lòng chuyển sang .docx.');
  }

  if (!text) {
    throw new Error('Không trích xuất được nội dung văn bản từ tệp DOCX.');
  }

  const datasetId = `ds-${meta.module}-${crypto.randomUUID().slice(0, 8)}`;
  const now = Date.now();

  const tx = db.transaction(() => {
    db.prepare(
      `INSERT INTO datasets (id, name, module, source, version, publication_date, import_date, license_info, format_version, status, is_sample)
       VALUES (?, ?, ?, ?, ?, ?, ?, ?, '1.0', 'draft', 0)`
    ).run(
      datasetId,
      meta.name,
      meta.module,
      meta.source,
      meta.version,
      meta.publicationDate ?? null,
      now,
      meta.licenseInfo
    );

    db.prepare(
      `INSERT INTO learning_materials (id, dataset_id, module, topic_or_part, title, content_text, sort_order)
       VALUES (?, ?, ?, ?, ?, ?, 1)`
    ).run(`mat-${crypto.randomUUID().slice(0, 8)}`, datasetId, meta.module, meta.topicOrPart, meta.title, text);
  });

  tx();
  return listDatasets(db).find((d) => d.id === datasetId)!;
}

export function importMediaFiles(filePaths: string[], subFolder = 'shared'): string[] {
  if (!app?.getPath) {
    throw new Error('Không thể xác định thư mục lưu media của ứng dụng.');
  }
  const mediaRoot = path.join(app.getPath('userData'), 'media', subFolder);
  if (!fs.existsSync(mediaRoot)) {
    fs.mkdirSync(mediaRoot, { recursive: true });
  }

  const importedPaths: string[] = [];
  for (const src of filePaths) {
    assertAllowedExtension(src, 'media');
    const fileName = path.basename(src);
    const dest = path.join(mediaRoot, fileName);
    fs.copyFileSync(src, dest);
    importedPaths.push(`${subFolder}/${fileName}`);
  }
  return importedPaths;
}

export function listDatasets(db: Database.Database): DatasetInfo[] {
  const rows = db
    .prepare(
      `SELECT d.id, d.name, d.module, d.source, d.version, d.publication_date as publicationDate,
              d.import_date as importDate, d.license_info as licenseInfo, d.format_version as formatVersion,
              d.status, d.is_sample as isSample,
              (SELECT COUNT(*) FROM questions q WHERE q.dataset_id = d.id) as questionCount,
              (SELECT COUNT(*) FROM learning_materials m WHERE m.dataset_id = d.id) as materialCount
       FROM datasets d
       WHERE d.module = 'toeic'
       ORDER BY d.import_date DESC`
    )
    .all() as Array<Omit<DatasetInfo, 'isSample'> & { isSample: number }>;

  return rows.map((r) => ({ ...r, isSample: r.isSample === 1 }));
}

export function previewDataset(db: Database.Database, datasetId: string): DatasetPreview | null {
  const ds = listDatasets(db).find((d) => d.id === datasetId);
  if (!ds) return null;

  const sampleQuestions = db
    .prepare(
      `SELECT id, topic_or_part as topicOrPart, question_text as questionText,
              correct_key as correctKey, is_critical as isCritical
       FROM questions WHERE dataset_id = ? LIMIT 10`
    )
    .all(datasetId) as Array<{
    id: string;
    topicOrPart: string;
    questionText: string;
    correctKey: string;
    isCritical: number;
  }>;

  const sampleMaterials = db
    .prepare(
      `SELECT id, topic_or_part as topicOrPart, title
       FROM learning_materials WHERE dataset_id = ? LIMIT 10`
    )
    .all(datasetId) as Array<{ id: string; topicOrPart: string; title: string }>;

  const validationErrors: string[] = [];
  if (ds.questionCount === 0 && ds.materialCount === 0) {
    validationErrors.push('Bộ dữ liệu không có câu hỏi hoặc tài liệu nào.');
  }
  if (!ds.licenseInfo || ds.licenseInfo.trim().length === 0) {
    validationErrors.push('Thiếu thông tin bản quyền / quyền sử dụng.');
  }

  return {
    dataset: ds,
    sampleQuestions: sampleQuestions.map((q) => ({ ...q, isCritical: q.isCritical === 1 })),
    sampleMaterials,
    validationErrors,
  };
}

export function activateDataset(db: Database.Database, datasetId: string): void {
  const inProgress = db
    .prepare("SELECT id FROM exam_sessions WHERE status = 'in_progress' LIMIT 1")
    .get();
  if (inProgress) {
    throw new Error('Không thể kích hoạt bộ dữ liệu mới khi đang có bài thi chưa hoàn thành.');
  }

  const target = db
    .prepare('SELECT id, module FROM datasets WHERE id = ?')
    .get(datasetId) as { id: string; module: ModuleType } | undefined;

  if (!target) {
    throw new Error('Không tìm thấy bộ dữ liệu.');
  }

  const tx = db.transaction(() => {
    db.prepare(
      `UPDATE datasets SET status = 'archived' WHERE module = ? AND status = 'active'`
    ).run(target.module);
    db.prepare(`UPDATE datasets SET status = 'active' WHERE id = ?`).run(datasetId);
  });
  tx();
}

export function deleteDraftDataset(db: Database.Database, datasetId: string): void {
  const target = db
    .prepare('SELECT status FROM datasets WHERE id = ?')
    .get(datasetId) as { status: string } | undefined;
  if (!target) return;
  if (target.status === 'active') {
    throw new Error('Không thể xóa bộ dữ liệu đang được kích hoạt.');
  }
  db.prepare('DELETE FROM datasets WHERE id = ?').run(datasetId);
}
