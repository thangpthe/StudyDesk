import React, { useEffect, useMemo, useState } from 'react';
import { LearningMaterial } from '@/shared/types/app';
import { formatVocabularyEntries } from './ToeicPage';

interface CleanVocabItem {
  id: string;
  word: string;
  meaning: string;
}

function shuffle<T>(items: T[]): T[] {
  const arr = [...items];
  for (let i = arr.length - 1; i > 0; i--) {
    const j = Math.floor(Math.random() * (i + 1));
    [arr[i], arr[j]] = [arr[j], arr[i]];
  }
  return arr;
}

interface VocabularyDetailViewProps {
  material: LearningMaterial;
  onBack: () => void;
  previousId: string | null;
  nextId: string | null;
  onNavigateMaterial: (id: string) => void;
}

export const VocabularyDetailView: React.FC<VocabularyDetailViewProps> = ({
  material,
  onBack,
  previousId,
  nextId,
  onNavigateMaterial,
}) => {
  const entries = useMemo(
    () => formatVocabularyEntries(material.contentText),
    [material.contentText]
  );

  const cleanItems: CleanVocabItem[] = useMemo(() => {
    const seen = new Set<string>();
    const list: CleanVocabItem[] = [];
    entries.forEach((e, idx) => {
      const word = e.word
        .replace(/^[-•*]\s*/, '')
        .replace(/\s*\([^)]*\)\s*$/, '')
        .replace(/\s+/g, ' ')
        .trim();
      const meaning = e.meaning.replace(/\s+/g, ' ').trim();
      if (!word || !meaning) return;
      const key = word.toLowerCase();
      if (seen.has(key)) return;
      seen.add(key);
      list.push({ id: `${material.id}-g-${idx}`, word, meaning });
    });
    return list;
  }, [entries, material.id]);

  return (
    <article className="theory-detail-page">
      <button type="button" className="theory-back-btn" onClick={onBack}>
        ← Quay lại danh sách
      </button>

      <div className="theory-detail-header">
        <div className="theory-topic-topline">
          <span className="theory-topic-dot purple" />
          Vocabulary
        </div>
        <h3>{material.title}</h3>
      </div>

      <div className="vocabulary-detail-panel">
        <div className="vocabulary-detail-intro">
          <strong>{entries.length} từ/cụm từ</strong>
        </div>
        <div className="vocabulary-table-wrap">
          <table className="vocabulary-table">
            <thead>
              <tr>
                <th>English</th>
                <th>Nghĩa tiếng Việt</th>
              </tr>
            </thead>
            <tbody>
              {entries.map((entry, index) => (
                <tr key={`${material.id}-${entry.word}-${index}`}>
                  <td>
                    <strong>{entry.word}</strong>
                  </td>
                  <td>{entry.meaning || 'Chưa có nghĩa được nhập'}</td>
                </tr>
              ))}
            </tbody>
          </table>
        </div>
      </div>

      {/* Game ghép thẻ khi học từ vựng */}
      {cleanItems.length >= 2 && (
        <section className="grammar-practice">
          <div className="grammar-practice-header">
            <div>
              <span className="theory-eyebrow">GHÉP THẺ TỪ VỰNG</span>
              <h3>Ghép cặp từ vựng trong bài</h3>
            </div>
          </div>

          <InlineWordMatch items={cleanItems} />
        </section>
      )}

      <div className="theory-detail-nav">
        <button
          type="button"
          disabled={!previousId}
          onClick={() => previousId && onNavigateMaterial(previousId)}
        >
          ← Bài trước
        </button>
        <button
          type="button"
          disabled={!nextId}
          onClick={() => nextId && onNavigateMaterial(nextId)}
        >
          Bài tiếp theo →
        </button>
      </div>
    </article>
  );
};

/* --- Chế độ 1: Ghép cặp nhanh --- */
const InlineWordMatch: React.FC<{ items: CleanVocabItem[] }> = ({ items }) => {
  const [roundItems, setRoundItems] = useState<CleanVocabItem[]>([]);
  const [left, setLeft] = useState<CleanVocabItem[]>([]);
  const [right, setRight] = useState<CleanVocabItem[]>([]);
  const [selLeft, setSelLeft] = useState<string | null>(null);
  const [selRight, setSelRight] = useState<string | null>(null);
  const [draggedId, setDraggedId] = useState<string | null>(null);
  const [dragSide, setDragSide] = useState<'left' | 'right' | null>(null);
  const [dropTargetId, setDropTargetId] = useState<string | null>(null);
  const [matched, setMatched] = useState<string[]>([]);
  const [wrong, setWrong] = useState(false);

  const startRound = () => {
    const picked = shuffle(items).slice(0, 6);
    setRoundItems(picked);
    setLeft(shuffle(picked));
    setRight(shuffle(picked));
    setSelLeft(null);
    setSelRight(null);
    setDraggedId(null);
    setDragSide(null);
    setDropTargetId(null);
    setMatched([]);
    setWrong(false);
  };

  useEffect(() => {
    startRound();
  }, [items]);

  const tryMatch = (lId: string | null, rId: string | null) => {
    if (!lId || !rId) return;
    if (lId === rId) {
      setMatched((prev) => [...prev, lId]);
      setSelLeft(null);
      setSelRight(null);
      setWrong(false);
    } else {
      setWrong(true);
      setTimeout(() => {
        setSelLeft(null);
        setSelRight(null);
        setWrong(false);
      }, 400);
    }
  };

  const done = roundItems.length > 0 && matched.length === roundItems.length;

  return (
    <div style={{ marginTop: 14 }}>
      {done ? (
        <div className="alert-box success">
          <strong>Tuyệt vời!</strong> Bạn đã ghép đúng cả {roundItems.length} cặp từ.
          <div style={{ marginTop: 10 }}>
            <button type="button" className="btn btn-primary" onClick={startRound}>
              Ghép lượt mới
            </button>
          </div>
        </div>
      ) : (
        <div>
          <p style={{ margin: '0 0 10px', fontSize: 13, color: 'var(--text-muted)' }}>
            Kéo thả thẻ từ tiếng Anh sang nghĩa tiếng Việt tương ứng (hoặc bấm chọn từng cặp).
          </p>
          <div className="match-board" style={{ marginTop: 0 }}>
            <div className="match-column">
              {left.map((item) => {
                const isMatched = matched.includes(item.id);
                const isSel = selLeft === item.id;
                const isDropOver = dragSide === 'right' && dropTargetId === item.id;
                return (
                  <button
                    key={item.id}
                    type="button"
                    disabled={isMatched}
                    draggable={!isMatched}
                    className={`match-card ${isMatched ? 'matched' : ''} ${isSel ? 'selected' : ''} ${isSel && wrong ? 'wrong' : ''} ${isDropOver ? 'drag-over' : ''}`}
                    onDragStart={(e) => {
                      if (isMatched || wrong) return;
                      e.dataTransfer.effectAllowed = 'move';
                      e.dataTransfer.setData('text/plain', item.id);
                      setDraggedId(item.id);
                      setDragSide('left');
                      setSelLeft(item.id);
                    }}
                    onDragEnd={() => {
                      setDraggedId(null);
                      setDragSide(null);
                      setDropTargetId(null);
                    }}
                    onDragOver={(e) => {
                      if (isMatched || dragSide !== 'right') return;
                      e.preventDefault();
                      setDropTargetId(item.id);
                    }}
                    onDragLeave={() => {
                      if (dropTargetId === item.id) setDropTargetId(null);
                    }}
                    onDrop={(e) => {
                      e.preventDefault();
                      setDropTargetId(null);
                      if (isMatched || dragSide !== 'right' || !draggedId) return;
                      setSelLeft(item.id);
                      tryMatch(item.id, draggedId);
                    }}
                    onClick={() => {
                      if (wrong) return;
                      if (selLeft === item.id) {
                        setSelLeft(null);
                        return;
                      }
                      setSelLeft(item.id);
                      tryMatch(item.id, selRight);
                    }}
                  >
                    <span className="drag-handle" aria-hidden="true">⋮⋮</span>
                    <span>{item.word}</span>
                  </button>
                );
              })}
            </div>
            <div className="match-column">
              {right.map((item) => {
                const isMatched = matched.includes(item.id);
                const isSel = selRight === item.id;
                const isDropOver = dragSide === 'left' && dropTargetId === item.id;
                return (
                  <button
                    key={item.id}
                    type="button"
                    disabled={isMatched}
                    draggable={!isMatched}
                    className={`match-card ${isMatched ? 'matched' : ''} ${isSel ? 'selected' : ''} ${isSel && wrong ? 'wrong' : ''} ${isDropOver ? 'drag-over' : ''}`}
                    onDragStart={(e) => {
                      if (isMatched || wrong) return;
                      e.dataTransfer.effectAllowed = 'move';
                      e.dataTransfer.setData('text/plain', item.id);
                      setDraggedId(item.id);
                      setDragSide('right');
                      setSelRight(item.id);
                    }}
                    onDragEnd={() => {
                      setDraggedId(null);
                      setDragSide(null);
                      setDropTargetId(null);
                    }}
                    onDragOver={(e) => {
                      if (isMatched || dragSide !== 'left') return;
                      e.preventDefault();
                      setDropTargetId(item.id);
                    }}
                    onDragLeave={() => {
                      if (dropTargetId === item.id) setDropTargetId(null);
                    }}
                    onDrop={(e) => {
                      e.preventDefault();
                      setDropTargetId(null);
                      if (isMatched || dragSide !== 'left' || !draggedId) return;
                      setSelRight(item.id);
                      tryMatch(draggedId, item.id);
                    }}
                    onClick={() => {
                      if (wrong) return;
                      if (selRight === item.id) {
                        setSelRight(null);
                        return;
                      }
                      setSelRight(item.id);
                      tryMatch(selLeft, item.id);
                    }}
                  >
                    <span className="drag-handle" aria-hidden="true">⋮⋮</span>
                    <span>{item.meaning}</span>
                  </button>
                );
              })}
            </div>
          </div>
        </div>
      )}
    </div>
  );
};
