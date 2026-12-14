import React, { useEffect, useState } from 'react';
import { DatasetInfo, DatasetPreview } from '@/shared/types/app';

export const DataManagerPanel: React.FC = () => {
  const [datasets, setDatasets] = useState<DatasetInfo[]>([]);
  const [preview, setPreview] = useState<DatasetPreview | null>(null);
  const [statusMsg, setStatusMsg] = useState<{ type: 'success' | 'danger'; text: string } | null>(null);

  const loadDatasets = () => window.studyDesk?.data.listDatasets().then(setDatasets).catch(console.error);
  useEffect(() => { loadDatasets(); }, []);

  const importToeic = async () => {
    if (!window.studyDesk) return;
    setStatusMsg(null);
    try {
      const result = await window.studyDesk.data.pickAndImportData('toeic');
      if (!result) return;
      loadDatasets();
      setStatusMsg({ type: 'success', text: result.kind === 'dataset' ? 'Đã nhập dữ liệu TOEIC. Hãy xem Preview trước khi kích hoạt.' : `Đã nhập ${(result.value as string[]).length} tệp media.` });
    } catch (err) {
      setStatusMsg({ type: 'danger', text: err instanceof Error ? err.message : 'Lỗi khi nhập dữ liệu TOEIC.' });
    }
  };

  const previewDataset = async (id: string) => setPreview((await window.studyDesk?.data.previewDataset(id)) ?? null);
  const deleteDraft = async (id: string) => { await window.studyDesk?.data.deleteDraft(id); loadDatasets(); };
  const activateDataset = async (id: string) => {
    if (!window.studyDesk) return;
    try { await window.studyDesk.data.activateDataset(id); setPreview(null); loadDatasets(); setStatusMsg({ type: 'success', text: 'Đã kích hoạt bộ dữ liệu TOEIC.' }); }
    catch (err) { setStatusMsg({ type: 'danger', text: err instanceof Error ? err.message : 'Không thể kích hoạt bộ dữ liệu.' }); }
  };

  return <div style={{ display: 'flex', flexDirection: 'column', gap: 16 }}>
    {statusMsg && <div className={`alert-box ${statusMsg.type}`}>{statusMsg.text}</div>}
    <div className="card"><h3 style={{ marginTop: 0 }}>Nhập dữ liệu TOEIC</h3><p style={{ color: 'var(--text-secondary)', fontSize: 13 }}>Chọn DOCX, MP3 hoặc hình ảnh. Sau khi nhập, dùng Preview để kiểm tra dữ liệu.</p><button type="button" className="btn btn-primary" onClick={importToeic}>Nhập dữ liệu TOEIC</button></div>
    <div className="card"><h3 style={{ marginTop: 0 }}>Danh sách bộ dữ liệu</h3><div style={{ display: 'flex', flexDirection: 'column', gap: 10 }}>
      {datasets.map((dataset) => <div key={dataset.id} style={{ display: 'flex', justifyContent: 'space-between', alignItems: 'center', gap: 12, padding: '10px 12px', border: '1px solid var(--border-color)', borderRadius: 6 }}><div><strong>{dataset.name}</strong> <span className="badge">TOEIC v{dataset.version}</span><div style={{ fontSize: 12, color: 'var(--text-muted)', marginTop: 4 }}>{dataset.questionCount} câu hỏi · {dataset.materialCount} tài liệu · Nguồn: {dataset.source}</div></div><div style={{ display: 'flex', gap: 8 }}><button type="button" className="btn" onClick={() => previewDataset(dataset.id)}>Xem trước</button>{dataset.status !== 'active' && <button type="button" className="btn" onClick={() => deleteDraft(dataset.id)}>Xóa</button>}</div></div>)}
    </div></div>
    {preview && <div className="modal-backdrop"><div className="modal-card" style={{ maxWidth: 640 }}><h3 style={{ marginTop: 0 }}>Xem trước: {preview.dataset.name}</h3><p style={{ fontSize: 13, color: 'var(--text-secondary)' }}>Phiên bản: {preview.dataset.version} · Câu hỏi: {preview.dataset.questionCount} · Tài liệu: {preview.dataset.materialCount}</p>{preview.validationErrors.length > 0 && <div className="alert-box danger">{preview.validationErrors.map((error) => <div key={error}>{error}</div>)}</div>}{preview.sampleQuestions.length > 0 && <div style={{ maxHeight: 220, overflowY: 'auto', marginBottom: 12 }}><strong>Mẫu câu hỏi:</strong>{preview.sampleQuestions.map((question) => <div key={question.id} style={{ fontSize: 13, padding: '6px 0', borderBottom: '1px solid var(--border-color)' }}>[{question.topicOrPart}] {question.questionText} (Đáp án: {question.correctKey})</div>)}</div>}<div style={{ display: 'flex', justifyContent: 'flex-end', gap: 8 }}><button type="button" className="btn" onClick={() => setPreview(null)}>Đóng</button>{preview.dataset.status !== 'active' && preview.validationErrors.length === 0 && <button type="button" className="btn btn-primary" onClick={() => activateDataset(preview.dataset.id)}>Phê duyệt &amp; Kích hoạt</button>}</div></div></div>}
  </div>;
};
