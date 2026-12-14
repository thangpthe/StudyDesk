import React, { useState } from 'react';

interface CustomExamModalProps {
  title: string;
  availableTopics: Array<{ id: string; label: string }>;
  maxQuestions: number;
  defaultCount: number;
  defaultMinutes: number;
  onCancel: () => void;
  onConfirm: (config: {
    questionCount: number;
    durationSeconds: number;
    topicsOrParts: string[];
  }) => void;
}

export const CustomExamModal: React.FC<CustomExamModalProps> = ({
  title,
  availableTopics,
  maxQuestions,
  defaultCount,
  defaultMinutes,
  onCancel,
  onConfirm,
}) => {
  const [questionCount, setQuestionCount] = useState(
    Math.min(defaultCount, Math.max(1, maxQuestions))
  );
  const [minutes, setMinutes] = useState(defaultMinutes);
  const [selectedTopics, setSelectedTopics] = useState<string[]>([]);
  const [confirmedWarning, setConfirmedWarning] = useState(false);

  const toggleTopic = (id: string) => {
    setSelectedTopics((prev) =>
      prev.includes(id) ? prev.filter((x) => x !== id) : [...prev, id]
    );
  };

  return (
    <div className="modal-backdrop">
      <div className="modal-card">
        <h3 style={{ marginTop: 0 }}>{title}</h3>

        <div className="form-field">
          <label htmlFor="custom-q-count">Số lượng câu hỏi (tối đa hiện có: {maxQuestions})</label>
          <input
            id="custom-q-count"
            type="number"
            min={1}
            max={Math.max(1, maxQuestions)}
            value={questionCount}
            onChange={(e) => setQuestionCount(Number(e.target.value))}
          />
        </div>

        <div className="form-field">
          <label htmlFor="custom-duration">Thời gian làm bài (phút)</label>
          <input
            id="custom-duration"
            type="number"
            min={1}
            max={180}
            value={minutes}
            onChange={(e) => setMinutes(Number(e.target.value))}
          />
        </div>

        {availableTopics.length > 0 && (
          <div className="form-field">
            <span>Phạm vi chủ đề / Part (bỏ trống = chọn tất cả):</span>
            <div style={{ display: 'flex', flexWrap: 'wrap', gap: 6 }}>
              {availableTopics.map((t) => {
                const active = selectedTopics.includes(t.id);
                return (
                  <button
                    key={t.id}
                    type="button"
                    className={`btn ${active ? 'btn-primary' : ''}`}
                    onClick={() => toggleTopic(t.id)}
                  >
                    {t.label}
                  </button>
                );
              })}
            </div>
          </div>
        )}

        <div className="alert-box warning">
          <strong>Lưu ý quan trọng:</strong>
          <p style={{ margin: '6px 0 8px' }}>
            Đây là bài thi luyện tập tùy chỉnh. Số lượng câu hỏi, thời gian và phạm vi nội dung có thể khác với kỳ thi chính thức. Kết quả của bài thi này không đại diện cho kết quả thi chính thức.
          </p>
          <label style={{ display: 'flex', alignItems: 'center', gap: 8, cursor: 'pointer' }}>
            <input
              type="checkbox"
              checked={confirmedWarning}
              onChange={(e) => setConfirmedWarning(e.target.checked)}
            />
            <span>Tôi đã hiểu và đồng ý bắt đầu bài thi tự chọn</span>
          </label>
        </div>

        <div style={{ display: 'flex', justifyContent: 'flex-end', gap: 8, marginTop: 14 }}>
          <button type="button" className="btn" onClick={onCancel}>
            Hủy
          </button>
          <button
            type="button"
            className="btn btn-primary"
            disabled={!confirmedWarning || questionCount <= 0 || minutes <= 0}
            onClick={() =>
              onConfirm({
                questionCount,
                durationSeconds: minutes * 60,
                topicsOrParts: selectedTopics,
              })
            }
          >
            Bắt đầu thi
          </button>
        </div>
      </div>
    </div>
  );
};
