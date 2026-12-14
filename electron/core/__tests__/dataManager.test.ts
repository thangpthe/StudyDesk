import { describe, it, expect, beforeEach } from 'vitest';
import Database from 'better-sqlite3';
import fs from 'node:fs';
import os from 'node:os';
import path from 'node:path';
import zlib from 'node:zlib';
import {
  activateDataset,
  assertAllowedExtension,
  importCsvDataset,
  importDocxDataset,
  importMediaFiles,
} from '../dataManagerService';

function createDb(): Database.Database {
  const db = new Database(':memory:');
  const sql = fs.readFileSync(
    path.resolve(__dirname, '../../infrastructure/db/migrations/001_init.sql'),
    'utf-8'
  );
  db.exec(sql);
  return db;
}

function createDocxFixture(filePath: string, withImage = true, withTable = true): void {
  const documentXml = withTable
    ? '<?xml version="1.0"?><w:document xmlns:w="http://schemas.openxmlformats.org/wordprocessingml/2006/main"><w:body><w:tbl><w:tr><w:tc><w:p><w:r><w:t>regulations</w:t></w:r></w:p></w:tc><w:tc><w:p><w:r><w:t>Question with image</w:t></w:r></w:p></w:tc><w:tc><w:p><w:r><w:t>A</w:t></w:r></w:p></w:tc><w:tc><w:p><w:r><w:t>B</w:t></w:r></w:p></w:tc><w:tc><w:p><w:r><w:t>C</w:t></w:r></w:p></w:tc><w:tc><w:p><w:r><w:t>D</w:t></w:r></w:p></w:tc><w:tc><w:p><w:r><w:t>B</w:t></w:r></w:p></w:tc><w:tc><w:p><w:r><w:t>Explanation</w:t></w:r></w:p></w:tc><w:tc><w:p><w:r><w:drawing><a:blip r:embed="rId1" xmlns:a="http://schemas.openxmlformats.org/drawingml/2006/main"/></w:drawing></w:r></w:p></w:tc></w:tr></w:tbl></w:body></w:document>'
    : '<?xml version="1.0"?><w:document xmlns:w="http://schemas.openxmlformats.org/wordprocessingml/2006/main"><w:body><w:p><w:r><w:t>Study notes only</w:t></w:r></w:p></w:body></w:document>';
  const rels = withImage
    ? '<?xml version="1.0"?><Relationships xmlns="http://schemas.openxmlformats.org/package/2006/relationships"><Relationship Id="rId1" Target="media/image1.png" /></Relationships>'
    : '<?xml version="1.0"?><Relationships xmlns="http://schemas.openxmlformats.org/package/2006/relationships" />';
  const entries: Array<[string, Buffer]> = [
    ['word/document.xml', Buffer.from(documentXml)],
    ['word/_rels/document.xml.rels', Buffer.from(rels)],
  ];
  if (withImage) entries.push(['word/media/image1.png', Buffer.from('fake-png')]);
  const chunks: Buffer[] = [];
  for (const [name, content] of entries) {
    const compressed = zlib.deflateRawSync(content);
    const header = Buffer.alloc(30);
    header.writeUInt32LE(0x04034b50, 0);
    header.writeUInt16LE(20, 4);
    header.writeUInt16LE(8, 8);
    header.writeUInt32LE(compressed.length, 18);
    header.writeUInt32LE(content.length, 22);
    header.writeUInt16LE(Buffer.byteLength(name), 26);
    chunks.push(header, Buffer.from(name), compressed);
  }
  fs.writeFileSync(filePath, Buffer.concat(chunks));
}

function createDescriptorDocxFixture(filePath: string): void {
  const content = Buffer.from('<?xml version="1.0"?><w:document xmlns:w="http://schemas.openxmlformats.org/wordprocessingml/2006/main"><w:body><w:tbl><w:tr><w:tc><w:p><w:r><w:t>regulations</w:t></w:r></w:p></w:tc><w:tc><w:p><w:r><w:t>Descriptor question</w:t></w:r></w:p></w:tc><w:tc><w:p><w:r><w:t>A</w:t></w:r></w:p></w:tc><w:tc><w:p><w:r><w:t>B</w:t></w:r></w:p></w:tc><w:tc><w:p><w:r><w:t>C</w:t></w:r></w:p></w:tc><w:tc><w:p><w:r><w:t>D</w:t></w:r></w:p></w:tc><w:tc><w:p><w:r><w:t>A</w:t></w:r></w:p></w:tc></w:tr></w:tbl></w:body></w:document>');
  const name = Buffer.from('word/document.xml');
  const compressed = zlib.deflateRawSync(content);
  const local = Buffer.alloc(30);
  local.writeUInt32LE(0x04034b50, 0); local.writeUInt16LE(20, 4); local.writeUInt16LE(0x08, 6); local.writeUInt16LE(8, 8);
  local.writeUInt16LE(name.length, 26);
  const descriptor = Buffer.alloc(16); descriptor.writeUInt32LE(0x08074b50, 0); descriptor.writeUInt32LE(compressed.length, 8); descriptor.writeUInt32LE(content.length, 12);
  const central = Buffer.alloc(46); central.writeUInt32LE(0x02014b50, 0); central.writeUInt16LE(20, 4); central.writeUInt16LE(20, 6); central.writeUInt16LE(0x08, 8); central.writeUInt16LE(8, 10); central.writeUInt32LE(compressed.length, 20); central.writeUInt32LE(content.length, 24); central.writeUInt16LE(name.length, 28);
  const centralOffset = local.length + name.length + compressed.length + descriptor.length;
  const eocd = Buffer.alloc(22); eocd.writeUInt32LE(0x06054b50, 0); eocd.writeUInt16LE(8, 8); eocd.writeUInt16LE(1, 10); eocd.writeUInt32LE(central.length + name.length, 12); eocd.writeUInt32LE(centralOffset, 16);
  fs.writeFileSync(filePath, Buffer.concat([local, name, compressed, descriptor, central, name, eocd]));
}

describe('Data Manager Service', () => {
  let db: Database.Database;

  beforeEach(() => {
    db = createDb();
  });

  it('từ chối định dạng PDF và JSON', () => {
    expect(() => assertAllowedExtension('sample.pdf', 'csv')).toThrow(/PDF/);
    expect(() => assertAllowedExtension('sample.json', 'doc')).toThrow(/JSON/);
  });

  it('nhập CSV thành công ở trạng thái draft và kích hoạt sau khi duyệt', () => {
    const tmpCsv = path.join(os.tmpdir(), `studydesk-test-${Date.now()}.csv`);
    fs.writeFileSync(
      tmpCsv,
      [
        'topic_or_part,question_text,option_a,option_b,correct_key,explanation,is_critical',
        'regulations,"Câu hỏi thử?","Đáp án A","Đáp án B",A,"Giải thích",1',
      ].join('\n'),
      'utf-8'
    );

    try {
      const ds = importCsvDataset(db, tmpCsv, {
        name: 'Bộ test CSV',
        module: 'toeic',
        source: 'local',
        version: '2.0.0',
        licenseInfo: 'Personal',
      });
      expect(ds.status).toBe('draft');
      expect(ds.questionCount).toBe(1);

      activateDataset(db, ds.id);
      const active = db
        .prepare("SELECT status FROM datasets WHERE id = ?")
        .get(ds.id) as { status: string };
      expect(active.status).toBe('active');
    } finally {
      if (fs.existsSync(tmpCsv)) fs.unlinkSync(tmpCsv);
    }
  });

  it('không cho phép kích hoạt dataset khi đang có bài thi chưa hoàn thành', () => {
    const tmpCsv = path.join(os.tmpdir(), `studydesk-test-lock-${Date.now()}.csv`);
    fs.writeFileSync(
      tmpCsv,
      'topic_or_part,question_text,option_a,option_b,correct_key\nregulations,"Q?","A","B",A',
      'utf-8'
    );

    try {
      const ds = importCsvDataset(db, tmpCsv, {
        name: 'Bộ test Lock',
        module: 'toeic',
        source: 'local',
        version: '2.0.0',
        licenseInfo: 'Personal',
      });

      const now = Date.now();
      db.prepare(
        `INSERT INTO exam_sessions (id, module, mode, status, dataset_id, dataset_version, config_json, started_at, expires_at)
         VALUES ('ex-1', 'toeic', 'custom', 'in_progress', 'ds', '1.0', '{}', ?, ?)`
      ).run(now, now + 60000);

      expect(() => activateDataset(db, ds.id)).toThrow(/đang có bài thi/);
    } finally {
      if (fs.existsSync(tmpCsv)) fs.unlinkSync(tmpCsv);
    }
  });
  it('nháº­p DOCX A1 thÃ nh cÃ¢u há»i vÃ  giá»¯ áº£nh nhÃºng trong cÃ¢u há»i', () => {
    const tmpDocx = path.join(os.tmpdir(), `studydesk-a1-${Date.now()}.docx`);
    createDocxFixture(tmpDocx);
    try {
      const ds = importDocxDataset(db, tmpDocx, {
        name: 'TOEIC DOCX', module: 'toeic', source: 'toeic', version: '1.0.0', licenseInfo: 'Personal',
      });
      expect(ds.questionCount).toBe(1);
      const q = db.prepare('SELECT module, topic_or_part, image_path, options_json, correct_key FROM questions WHERE dataset_id = ?').get(ds.id) as { module: string; topic_or_part: string; image_path: string | null; options_json: string; correct_key: string };
      expect(q.module).toBe('toeic');
      expect(q.topic_or_part).toBe('regulations');
      expect(q.image_path).toContain('toeic');
      expect(JSON.parse(q.options_json)).toHaveLength(4);
      expect(q.correct_key).toBe('B');
    } finally {
      if (fs.existsSync(tmpDocx)) fs.unlinkSync(tmpDocx);
    }
  });

  it('nháº­p DOCX cÃ³ data descriptor', () => {
    const tmpDocx = path.join(os.tmpdir(), `studydesk-descriptor-${Date.now()}.docx`);
    createDescriptorDocxFixture(tmpDocx);
    try {
      const ds = importDocxDataset(db, tmpDocx, {
        name: 'Descriptor DOCX', module: 'toeic', source: 'local', version: '1.0.0', licenseInfo: 'Personal',
      });
      expect(ds.questionCount).toBe(1);
    } finally {
      if (fs.existsSync(tmpDocx)) fs.unlinkSync(tmpDocx);
    }
  });

  it('nháº­p DOCX khÃ´ng cÃ³ báº£ng cÃ¢u há»i thÃ nh tÃ i liá»‡u', () => {
    const tmpDocx = path.join(os.tmpdir(), `studydesk-material-${Date.now()}.docx`);
    createDocxFixture(tmpDocx, false, false);
    try {
      const ds = importDocxDataset(db, tmpDocx, {
        name: 'TOEIC material', module: 'toeic', source: 'local', version: '1.0.0', licenseInfo: 'Personal',
      });
      expect(ds.questionCount).toBe(0);
      expect(ds.materialCount).toBe(1);
    } finally {
      if (fs.existsSync(tmpDocx)) fs.unlinkSync(tmpDocx);
    }
  });

  it('khÃ´ng cho phÃ©p nháº­p media Ä‘á»™c láº­p cho A1', () => {
    expect(() => importMediaFiles(['question.png'], 'toeic')).toThrow(/thư mục lưu media/);
  });
});
