import React, { useEffect, useMemo, useState } from 'react';
import { LearningMaterial, QuestionItem } from '@/shared/types/app';
import { formatGrammarPractice, formatVocabularyEntries } from './ToeicPage';
import { buildQuestionTutorExplanation, buildVocabTutorExplanation } from './tutorExplanation';
import { TutorExplanationBox } from './TutorExplanationBox';

type MiniGameId = 'word-match' | 'error-fix' | 'vocab-recall' | 'speed-quiz';

interface ToeicMiniGamesProps {
  materials: LearningMaterial[];
  part5Questions: QuestionItem[];
}

interface VocabCardItem {
  id: string;
  word: string;
  meaning: string;
  topicTitle: string;
}

interface QuizItem {
  id: string;
  prompt: string;
  options: Array<{ key: string; text: string }>;
  correctKey: string;
  explanation: string;
}

function shuffle<T>(items: T[]): T[] {
  const arr = [...items];
  for (let i = arr.length - 1; i > 0; i--) {
    const j = Math.floor(Math.random() * (i + 1));
    [arr[i], arr[j]] = [arr[j], arr[i]];
  }
  return arr;
}

export function extractVocabPool(materials: LearningMaterial[]): VocabCardItem[] {
  const items: VocabCardItem[] = [];
  const seenWords = new Set<string>();
  const seenMeanings = new Set<string>();

  for (const m of materials) {
    if (m.topicOrPart !== 'vocabulary') continue;
    const entries = formatVocabularyEntries(m.contentText);
    entries.forEach((e, idx) => {
      const cleanWord = e.word
        .replace(/^[-•*]\s*/, '')
        .replace(/\s*\([^)]*\)\s*$/, '')
        .replace(/\s+/g, ' ')
        .trim();
      const cleanMeaning = e.meaning.replace(/\s+/g, ' ').trim();

      if (!cleanWord || !cleanMeaning) return;

      const wordKey = cleanWord.toLowerCase();
      const meaningKey = cleanMeaning.toLowerCase();
      if (seenWords.has(wordKey) || seenMeanings.has(meaningKey)) return;

      seenWords.add(wordKey);
      seenMeanings.add(meaningKey);
      items.push({
        id: `${m.id}-v-${idx}`,
        word: cleanWord,
        meaning: cleanMeaning,
        topicTitle: m.title,
      });
    });
  }
  return items;
}

/** Âm thanh phản hồi nhẹ bằng Web Audio API (không cần file âm thanh ngoài) */
function playTone(type: 'correct' | 'wrong' | 'finish', enabled: boolean): void {
  if (!enabled || typeof window === 'undefined') return;
  try {
    const AudioCtx = window.AudioContext || (window as unknown as { webkitAudioContext: typeof AudioContext }).webkitAudioContext;
    if (!AudioCtx) return;
    const ctx = new AudioCtx();
    const osc = ctx.createOscillator();
    const gain = ctx.createGain();
    osc.connect(gain);
    gain.connect(ctx.destination);
    gain.gain.value = 0.08;

    if (type === 'correct') {
      osc.frequency.setValueAtTime(523.25, ctx.currentTime);
      osc.frequency.setValueAtTime(659.25, ctx.currentTime + 0.08);
      osc.start();
      osc.stop(ctx.currentTime + 0.18);
    } else if (type === 'wrong') {
      osc.type = 'sawtooth';
      osc.frequency.setValueAtTime(220, ctx.currentTime);
      osc.frequency.setValueAtTime(175, ctx.currentTime + 0.1);
      osc.start();
      osc.stop(ctx.currentTime + 0.22);
    } else {
      osc.frequency.setValueAtTime(523.25, ctx.currentTime);
      osc.frequency.setValueAtTime(659.25, ctx.currentTime + 0.09);
      osc.frequency.setValueAtTime(783.99, ctx.currentTime + 0.18);
      osc.start();
      osc.stop(ctx.currentTime + 0.35);
    }
  } catch {
    // Bỏ qua nếu trình duyệt/Electron chặn audio context
  }
}

function getRankBadge(accuracy: number): { label: string; tone: string } {
  if (accuracy >= 90) return { label: 'Xuất sắc 🏆', tone: 'gold' };
  if (accuracy >= 70) return { label: 'Rất tốt ⭐', tone: 'blue' };
  if (accuracy >= 50) return { label: 'Khá ổn 👍', tone: 'purple' };
  return { label: 'Cần ôn thêm 💪', tone: 'muted' };
}

const QuizSummaryCard: React.FC<{
  title: string;
  score: number;
  correctCount: number;
  totalCount: number;
  bestStreak: number;
  onReplay: () => void;
  onExit: () => void;
}> = ({ title, score, correctCount, totalCount, bestStreak, onReplay, onExit }) => {
  const accuracy = totalCount > 0 ? Math.round((correctCount / totalCount) * 100) : 0;
  const rank = getRankBadge(accuracy);

  return (
    <div className="qz-summary">
      <div className={`qz-rank-pill ${rank.tone}`}>{rank.label}</div>
      <h3>{title}</h3>
      <div className="qz-accuracy-bar">
        <div className="qz-accuracy-fill" style={{ width: `${accuracy}%` }} />
      </div>
      <p className="qz-accuracy-label">Độ chính xác: {accuracy}% ({correctCount}/{totalCount})</p>

      <div className="qz-stat-grid">
        <div className="qz-stat-box">
          <span>Tổng điểm</span>
          <strong>{score}</strong>
        </div>
        <div className="qz-stat-box">
          <span>Câu đúng</span>
          <strong style={{ color: 'var(--success)' }}>{correctCount}</strong>
        </div>
        <div className="qz-stat-box">
          <span>Chuỗi cao nhất</span>
          <strong style={{ color: 'var(--warning)' }}>🔥 {bestStreak}x</strong>
        </div>
      </div>

      <div className="qz-summary-actions">
        <button type="button" className="btn btn-primary" onClick={onReplay}>
          Chơi lại ngay
        </button>
        <button type="button" className="btn" onClick={onExit}>
          Chọn Mini Game khác
        </button>
      </div>
    </div>
  );
};

export const ToeicMiniGames: React.FC<ToeicMiniGamesProps> = ({
  materials,
  part5Questions,
}) => {
  const theoryMaterials = useMemo(
    () => materials.filter((m) => m.topicOrPart === 'grammar' || m.topicOrPart === 'vocabulary'),
    [materials]
  );

  const [selectedTopicIds, setSelectedTopicIds] = useState<string[]>([]);
  const [pendingGame, setPendingGame] = useState<MiniGameId | null>(null);
  const [activeGame, setActiveGame] = useState<MiniGameId | null>(null);
  const [soundEnabled, setSoundEnabled] = useState(true);
  const [topicError, setTopicError] = useState<string | null>(null);

  const activeMaterials = useMemo(
    () =>
      selectedTopicIds.length > 0
        ? theoryMaterials.filter((m) => selectedTopicIds.includes(m.id))
        : [],
    [theoryMaterials, selectedTopicIds]
  );

  const vocabPool: VocabCardItem[] = useMemo(
    () => extractVocabPool(activeMaterials),
    [activeMaterials]
  );

  const grammarQuizPool: QuizItem[] = useMemo(() => {
    const items: QuizItem[] = [];
    for (const m of activeMaterials) {
      if (m.topicOrPart !== 'grammar') continue;
      const parsed = formatGrammarPractice(m.contentText);
      parsed.forEach((p, idx) => {
        items.push({
          id: `${m.id}-g-${idx}`,
          prompt: `[${m.title}] ${p.prompt}`,
          options: p.options,
          correctKey: p.correctKey,
          explanation: p.explanation,
        });
      });
    }
    if (items.length === 0) {
      part5Questions.forEach((q) => {
        items.push({
          id: q.id,
          prompt: q.questionText,
          options: q.options,
          correctKey: q.correctKey,
          explanation: q.explanation,
        });
      });
    }
    return items;
  }, [activeMaterials, part5Questions]);

  const toggleTopic = (id: string) => {
    setSelectedTopicIds((prev) =>
      prev.includes(id) ? prev.filter((x) => x !== id) : [...prev, id]
    );
  };

  const selectByCategory = (cat: 'all' | 'grammar' | 'vocabulary') => {
    if (cat === 'all') {
      setSelectedTopicIds(theoryMaterials.map((m) => m.id));
    } else {
      setSelectedTopicIds(
        theoryMaterials.filter((m) => m.topicOrPart === cat).map((m) => m.id)
      );
    }
  };

  const pickerMaterials = useMemo(() => {
    if (pendingGame === 'word-match' || pendingGame === 'vocab-recall') {
      return theoryMaterials.filter((m) => m.topicOrPart === 'vocabulary');
    }
    if (pendingGame === 'error-fix') {
      return theoryMaterials.filter((m) => m.topicOrPart === 'grammar');
    }
    return theoryMaterials;
  }, [pendingGame, theoryMaterials]);

  if (activeGame === 'word-match') {
    return (
      <WordMatchGame
        vocabPool={vocabPool}
        soundEnabled={soundEnabled}
        onToggleSound={() => setSoundEnabled((s) => !s)}
        onExit={() => setActiveGame(null)}
      />
    );
  }

  if (activeGame === 'error-fix') {
    return (
      <ErrorFixGame
        quizPool={grammarQuizPool}
        soundEnabled={soundEnabled}
        onToggleSound={() => setSoundEnabled((s) => !s)}
        onExit={() => setActiveGame(null)}
      />
    );
  }

  if (activeGame === 'vocab-recall') {
    return (
      <VocabRecallGame
        vocabPool={vocabPool}
        soundEnabled={soundEnabled}
        onToggleSound={() => setSoundEnabled((s) => !s)}
        onExit={() => setActiveGame(null)}
      />
    );
  }

  if (activeGame === 'speed-quiz') {
    return (
      <SpeedQuizGame
        vocabPool={vocabPool}
        grammarPool={grammarQuizPool}
        soundEnabled={soundEnabled}
        onToggleSound={() => setSoundEnabled((s) => !s)}
        onExit={() => setActiveGame(null)}
      />
    );
  }

  const openTopicPicker = (game: MiniGameId) => {
    setTopicError(null);
    const matching =
      game === 'word-match' || game === 'vocab-recall'
        ? theoryMaterials.filter((m) => m.topicOrPart === 'vocabulary')
        : game === 'error-fix'
          ? theoryMaterials.filter((m) => m.topicOrPart === 'grammar')
          : theoryMaterials;
    setSelectedTopicIds(matching.map((m) => m.id));
    setPendingGame(game);
  };

  const confirmStartGame = () => {
    if (!pendingGame) return;
    if (selectedTopicIds.length === 0) {
      setTopicError('Vui lòng chọn ít nhất 1 chủ đề để bắt đầu.');
      return;
    }
    if ((pendingGame === 'word-match' || pendingGame === 'vocab-recall') && vocabPool.length < (pendingGame === 'word-match' ? 2 : 1)) {
      setTopicError('Chủ đề đã chọn chưa đủ từ vựng, hãy chọn thêm chủ đề khác.');
      return;
    }
    if (pendingGame === 'error-fix' && grammarQuizPool.length === 0) {
      setTopicError('Chủ đề đã chọn chưa có câu ngữ pháp, hãy chọn thêm chủ đề khác.');
      return;
    }
    if (pendingGame === 'speed-quiz' && vocabPool.length < 2 && grammarQuizPool.length === 0) {
      setTopicError('Chủ đề đã chọn chưa đủ dữ liệu, hãy chọn thêm chủ đề khác.');
      return;
    }
    setTopicError(null);
    setActiveGame(pendingGame);
    setPendingGame(null);
  };

  const gameTitles: Record<MiniGameId, string> = {
    'word-match': '1. Ghép cặp Từ vựng',
    'error-fix': '2. Sửa lỗi Ngữ pháp',
    'vocab-recall': '3. Nhớ từ theo nghĩa',
    'speed-quiz': '4. Thử thách 60 giây',
  };

  return (
    <div style={{ display: 'flex', flexDirection: 'column', gap: 16 }}>
      <div style={{ display: 'flex', justifyContent: 'space-between', alignItems: 'center', flexWrap: 'wrap', gap: 10 }}>
        <p style={{ margin: 0, color: 'var(--text-secondary)', fontSize: 13 }}>
          Chọn một mini game bên dưới và nhấn <strong>Bắt đầu chơi</strong> để chọn chủ đề bạn muốn ôn luyện.
        </p>
        <button type="button" className="btn" onClick={() => setSoundEnabled((s) => !s)}>
          {soundEnabled ? '🔊 Âm thanh: Bật' : '🔇 Âm thanh: Tắt'}
        </button>
      </div>

      {/* Danh sách 4 Mini Game (không hiển thị số lượng từ bên ngoài) */}
      <div className="minigame-grid">
        <div className="card minigame-card qz-lobby-card qz-tone-purple">
          <span className="badge">Vocabulary</span>
          <h3>1. Ghép cặp Từ vựng</h3>
          <p>Nối nhanh từ tiếng Anh với nghĩa tiếng Việt để giữ chuỗi combo điểm.</p>
          <button
            type="button"
            className="btn btn-primary"
            onClick={() => openTopicPicker('word-match')}
          >
            Bắt đầu chơi →
          </button>
        </div>

        <div className="card minigame-card qz-lobby-card qz-tone-blue">
          <span className="badge">Grammar</span>
          <h3>2. Sửa lỗi Ngữ pháp</h3>
          <p>Chọn đáp án đúng theo thẻ màu Quizizz, tích lũy streak và xem giải thích ngay.</p>
          <button
            type="button"
            className="btn btn-primary"
            onClick={() => openTopicPicker('error-fix')}
          >
            Bắt đầu chơi →
          </button>
        </div>

        <div className="card minigame-card qz-lobby-card qz-tone-teal">
          <span className="badge">Vocabulary</span>
          <h3>3. Nhớ từ theo nghĩa</h3>
          <p>Xem nghĩa tiếng Việt cùng ô chữ gợi ý trực quan và gõ lại từ tiếng Anh.</p>
          <button
            type="button"
            className="btn btn-primary"
            onClick={() => openTopicPicker('vocab-recall')}
          >
            Bắt đầu chơi →
          </button>
        </div>

        <div className="card minigame-card qz-lobby-card qz-tone-amber">
          <span className="badge">Grammar &amp; Vocab</span>
          <h3>4. Thử thách 60 giây</h3>
          <p>Đua tốc độ 60 giây với 4 thẻ màu Quizizz và bảng tổng kết xếp hạng.</p>
          <button
            type="button"
            className="btn btn-primary"
            onClick={() => openTopicPicker('speed-quiz')}
          >
            Bắt đầu chơi →
          </button>
        </div>
      </div>

      {/* Hộp thoại chọn chủ đề trước khi bắt đầu chơi */}
      {pendingGame && (
        <div className="modal-backdrop">
          <div className="modal-card" style={{ maxWidth: 620 }}>
            <h3 style={{ marginTop: 0, marginBottom: 6 }}>
              Chọn chủ đề — {gameTitles[pendingGame]}
            </h3>
            <p style={{ margin: '0 0 12px', fontSize: 13, color: 'var(--text-secondary)' }}>
              Chọn 1 hoặc nhiều chủ đề bạn muốn ôn tập trong lượt chơi này.
            </p>

            <div style={{ display: 'flex', gap: 6, flexWrap: 'wrap', marginBottom: 12 }}>
              <button
                type="button"
                className="btn"
                onClick={() => setSelectedTopicIds(pickerMaterials.map((m) => m.id))}
              >
                Chọn tất cả
              </button>
              {pendingGame === 'speed-quiz' && (
                <>
                  <button type="button" className="btn" onClick={() => selectByCategory('grammar')}>
                    Chỉ Grammar
                  </button>
                  <button type="button" className="btn" onClick={() => selectByCategory('vocabulary')}>
                    Chỉ Vocabulary
                  </button>
                </>
              )}
              <button type="button" className="btn" onClick={() => setSelectedTopicIds([])}>
                Bỏ chọn
              </button>
            </div>

            <div className="minigame-topic-chips" style={{ maxHeight: 240, overflowY: 'auto', marginBottom: 12 }}>
              {pickerMaterials.map((m) => {
                const active = selectedTopicIds.includes(m.id);
                return (
                  <button
                    key={m.id}
                    type="button"
                    className={`minigame-topic-chip ${active ? 'active' : ''}`}
                    onClick={() => {
                      setTopicError(null);
                      toggleTopic(m.id);
                    }}
                  >
                    <span className={`theory-topic-dot ${m.topicOrPart === 'grammar' ? 'blue' : 'purple'}`} />
                    <span>{m.title}</span>
                  </button>
                );
              })}
            </div>

            {topicError && <div className="alert-box danger">{topicError}</div>}

            <div style={{ display: 'flex', justifyContent: 'flex-end', gap: 8, marginTop: 14 }}>
              <button type="button" className="btn" onClick={() => setPendingGame(null)}>
                Hủy
              </button>
              <button type="button" className="btn btn-primary" onClick={confirmStartGame}>
                Vào chơi ngay →
              </button>
            </div>
          </div>
        </div>
      )}
    </div>
  );
};

interface GamePropsBase {
  soundEnabled: boolean;
  onToggleSound: () => void;
  onExit: () => void;
}

/* ---------------- 1. GHÉP CẶP TỪ VỰNG ---------------- */
const WordMatchGame: React.FC<{ vocabPool: VocabCardItem[] } & GamePropsBase> = ({
  vocabPool,
  soundEnabled,
  onToggleSound,
  onExit,
}) => {
  const [roundItems, setRoundItems] = useState<VocabCardItem[]>([]);
  const [leftCards, setLeftCards] = useState<VocabCardItem[]>([]);
  const [rightCards, setRightCards] = useState<VocabCardItem[]>([]);
  const [selectedLeft, setSelectedLeft] = useState<string | null>(null);
  const [selectedRight, setSelectedRight] = useState<string | null>(null);
  const [draggedId, setDraggedId] = useState<string | null>(null);
  const [dragSide, setDragSide] = useState<'left' | 'right' | null>(null);
  const [dropTargetId, setDropTargetId] = useState<string | null>(null);
  const [matchedIds, setMatchedIds] = useState<string[]>([]);
  const [attempts, setAttempts] = useState(0);
  const [score, setScore] = useState(0);
  const [streak, setStreak] = useState(0);
  const [bestStreak, setBestStreak] = useState(0);
  const [wrongPair, setWrongPair] = useState(false);

  const startRound = () => {
    const picked = shuffle(vocabPool).slice(0, 6);
    setRoundItems(picked);
    setLeftCards(shuffle(picked));
    setRightCards(shuffle(picked));
    setSelectedLeft(null);
    setSelectedRight(null);
    setDraggedId(null);
    setDragSide(null);
    setDropTargetId(null);
    setMatchedIds([]);
    setAttempts(0);
    setScore(0);
    setStreak(0);
    setBestStreak(0);
    setWrongPair(false);
  };

  useEffect(() => {
    startRound();
  }, [vocabPool]);

  const checkMatch = (leftId: string | null, rightId: string | null) => {
    if (!leftId || !rightId) return;
    setAttempts((a) => a + 1);
    if (leftId === rightId) {
      const nextStreak = streak + 1;
      const nextMatched = [...matchedIds, leftId];
      setMatchedIds(nextMatched);
      setStreak(nextStreak);
      setBestStreak((b) => Math.max(b, nextStreak));
      setScore((s) => s + 100 + nextStreak * 20);
      setSelectedLeft(null);
      setSelectedRight(null);
      setWrongPair(false);
      playTone(nextMatched.length === roundItems.length ? 'finish' : 'correct', soundEnabled);
    } else {
      setStreak(0);
      setWrongPair(true);
      playTone('wrong', soundEnabled);
      setTimeout(() => {
        setSelectedLeft(null);
        setSelectedRight(null);
        setWrongPair(false);
      }, 450);
    }
  };

  const completed = roundItems.length > 0 && matchedIds.length === roundItems.length;
  const progressPct = roundItems.length > 0 ? Math.round((matchedIds.length / roundItems.length) * 100) : 0;

  return (
    <div className="qz-arena">
      <div className="qz-progress-track">
        <div className="qz-progress-fill" style={{ width: `${progressPct}%` }} />
      </div>

      <div className="qz-hud">
        <button type="button" className="theory-back-btn" onClick={onExit}>
          ← Thoát
        </button>
        <div className="qz-hud-pills">
          <span className="qz-pill">Cặp: {matchedIds.length}/{roundItems.length}</span>
          <span className="qz-pill qz-pill-streak">🔥 {streak}x</span>
          <span className="qz-pill qz-pill-score">⭐ {score}</span>
          <button type="button" className="qz-sound-btn" onClick={onToggleSound}>
            {soundEnabled ? '🔊' : '🔇'}
          </button>
        </div>
      </div>

      {completed ? (
        <QuizSummaryCard
          title="Hoàn thành Ghép cặp Từ vựng!"
          score={score}
          correctCount={roundItems.length}
          totalCount={attempts}
          bestStreak={bestStreak}
          onReplay={startRound}
          onExit={onExit}
        />
      ) : (
        <div>
          <h3 className="qz-question-prompt">Kéo thả thẻ từ tiếng Anh vào nghĩa tiếng Việt tương ứng (hoặc bấm chọn)</h3>
          <div className="match-board">
            <div className="match-column">
              {leftCards.map((item) => {
                const isMatched = matchedIds.includes(item.id);
                const isSelected = selectedLeft === item.id;
                const isDropOver = dragSide === 'right' && dropTargetId === item.id;
                return (
                  <button
                    key={item.id}
                    type="button"
                    disabled={isMatched}
                    draggable={!isMatched}
                    className={`match-card qz-match-left ${isMatched ? 'matched' : ''} ${isSelected ? 'selected' : ''} ${isSelected && wrongPair ? 'wrong' : ''} ${isDropOver ? 'drag-over' : ''}`}
                    onDragStart={(e) => {
                      if (isMatched || wrongPair) return;
                      e.dataTransfer.effectAllowed = 'move';
                      e.dataTransfer.setData('text/plain', item.id);
                      setDraggedId(item.id);
                      setDragSide('left');
                      setSelectedLeft(item.id);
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
                      setSelectedLeft(item.id);
                      checkMatch(item.id, draggedId);
                    }}
                    onClick={() => {
                      if (wrongPair) return;
                      if (selectedLeft === item.id) {
                        setSelectedLeft(null);
                        return;
                      }
                      setSelectedLeft(item.id);
                      checkMatch(item.id, selectedRight);
                    }}
                  >
                    <span className="drag-handle" aria-hidden="true">⋮⋮</span>
                    <span>{item.word}</span>
                  </button>
                );
              })}
            </div>

            <div className="match-column">
              {rightCards.map((item) => {
                const isMatched = matchedIds.includes(item.id);
                const isSelected = selectedRight === item.id;
                const isDropOver = dragSide === 'left' && dropTargetId === item.id;
                return (
                  <button
                    key={item.id}
                    type="button"
                    disabled={isMatched}
                    draggable={!isMatched}
                    className={`match-card qz-match-right ${isMatched ? 'matched' : ''} ${isSelected ? 'selected' : ''} ${isSelected && wrongPair ? 'wrong' : ''} ${isDropOver ? 'drag-over' : ''}`}
                    onDragStart={(e) => {
                      if (isMatched || wrongPair) return;
                      e.dataTransfer.effectAllowed = 'move';
                      e.dataTransfer.setData('text/plain', item.id);
                      setDraggedId(item.id);
                      setDragSide('right');
                      setSelectedRight(item.id);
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
                      setSelectedRight(item.id);
                      checkMatch(draggedId, item.id);
                    }}
                    onClick={() => {
                      if (wrongPair) return;
                      if (selectedRight === item.id) {
                        setSelectedRight(null);
                        return;
                      }
                      setSelectedRight(item.id);
                      checkMatch(selectedLeft, item.id);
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

/* ---------------- 2. SỬA LỖI NGỮ PHÁP (QUIZIZZ TILES) ---------------- */
const ErrorFixGame: React.FC<{ quizPool: QuizItem[] } & GamePropsBase> = ({
  quizPool,
  soundEnabled,
  onToggleSound,
  onExit,
}) => {
  const [items, setItems] = useState<QuizItem[]>([]);
  const [index, setIndex] = useState(0);
  const [selectedKey, setSelectedKey] = useState<string | null>(null);
  const [correctCount, setCorrectCount] = useState(0);
  const [score, setScore] = useState(0);
  const [streak, setStreak] = useState(0);
  const [bestStreak, setBestStreak] = useState(0);

  const reset = () => {
    setItems(shuffle(quizPool).slice(0, 10));
    setIndex(0);
    setSelectedKey(null);
    setCorrectCount(0);
    setScore(0);
    setStreak(0);
    setBestStreak(0);
  };

  useEffect(() => {
    reset();
  }, [quizPool]);

  const current = items[index];
  const finished = items.length > 0 && index >= items.length;
  const progressPct = items.length > 0 ? Math.round((index / items.length) * 100) : 0;

  const handleChoose = (key: string) => {
    if (!current || selectedKey) return;
    setSelectedKey(key);
    const isOk = key === current.correctKey;
    if (isOk) {
      const nextStreak = streak + 1;
      setCorrectCount((c) => c + 1);
      setStreak(nextStreak);
      setBestStreak((b) => Math.max(b, nextStreak));
      setScore((s) => s + 100 + Math.min(nextStreak, 5) * 20);
      playTone(index + 1 >= items.length ? 'finish' : 'correct', soundEnabled);
    } else {
      setStreak(0);
      playTone('wrong', soundEnabled);
    }
  };

  return (
    <div className="qz-arena">
      <div className="qz-progress-track">
        <div className="qz-progress-fill" style={{ width: `${finished ? 100 : progressPct}%` }} />
      </div>

      <div className="qz-hud">
        <button type="button" className="theory-back-btn" onClick={onExit}>
          ← Thoát
        </button>
        <div className="qz-hud-pills">
          <span className="qz-pill">Câu {Math.min(index + 1, items.length)}/{items.length}</span>
          <span className="qz-pill qz-pill-streak">🔥 {streak}x</span>
          <span className="qz-pill qz-pill-score">⭐ {score}</span>
          <button type="button" className="qz-sound-btn" onClick={onToggleSound}>
            {soundEnabled ? '🔊' : '🔇'}
          </button>
        </div>
      </div>

      {finished ? (
        <QuizSummaryCard
          title="Hoàn thành Sửa lỗi Ngữ pháp!"
          score={score}
          correctCount={correctCount}
          totalCount={items.length}
          bestStreak={bestStreak}
          onReplay={reset}
          onExit={onExit}
        />
      ) : current ? (
        <div>
          <div className="qz-question-box">
            <p className="qz-question-prompt">{current.prompt}</p>
          </div>

          <div className="qz-tile-grid">
            {current.options.map((opt, idx) => {
              let stateCls = '';
              if (selectedKey) {
                if (opt.key === current.correctKey) stateCls = 'qz-tile-correct';
                else if (opt.key === selectedKey) stateCls = 'qz-tile-wrong';
                else stateCls = 'qz-tile-dimmed';
              }
              return (
                <button
                  key={opt.key}
                  type="button"
                  disabled={Boolean(selectedKey)}
                  className={`qz-tile qz-color-${idx % 4} ${stateCls}`}
                  onClick={() => handleChoose(opt.key)}
                >
                  <span className="qz-tile-key">{opt.key}</span>
                  <span className="qz-tile-text">{opt.text}</span>
                </button>
              );
            })}
          </div>

          {selectedKey && (
            <div>
              <div className={`qz-feedback-banner ${selectedKey === current.correctKey ? 'ok' : 'bad'}`}>
                <div>
                  <strong>
                    {selectedKey === current.correctKey
                      ? `Chính xác! ${streak >= 2 ? `🔥 Chuỗi ${streak} câu đúng!` : ''}`
                      : `Chưa đúng — Đáp án đúng là ${current.correctKey}`}
                  </strong>
                </div>
                <button
                  type="button"
                  className="btn btn-primary"
                  onClick={() => {
                    setIndex((i) => i + 1);
                    setSelectedKey(null);
                  }}
                >
                  {index + 1 >= items.length ? 'Xem kết quả →' : 'Câu tiếp theo →'}
                </button>
              </div>
              <TutorExplanationBox
                tutor={buildQuestionTutorExplanation({
                  questionText: current.prompt,
                  options: current.options,
                  correctKey: current.correctKey,
                  explanation: current.explanation,
                })}
              />
            </div>
          )}
        </div>
      ) : null}
    </div>
  );
};

/* ---------------- 3. NHỚ TỪ THEO NGHĨA (LETTER TILES) ---------------- */
const VocabRecallGame: React.FC<{ vocabPool: VocabCardItem[] } & GamePropsBase> = ({
  vocabPool,
  soundEnabled,
  onToggleSound,
  onExit,
}) => {
  const [items, setItems] = useState<VocabCardItem[]>([]);
  const [index, setIndex] = useState(0);
  const [answer, setAnswer] = useState('');
  const [checked, setChecked] = useState<boolean | null>(null);
  const [correctCount, setCorrectCount] = useState(0);
  const [score, setScore] = useState(0);
  const [streak, setStreak] = useState(0);
  const [bestStreak, setBestStreak] = useState(0);

  const reset = () => {
    setItems(shuffle(vocabPool).slice(0, 10));
    setIndex(0);
    setAnswer('');
    setChecked(null);
    setCorrectCount(0);
    setScore(0);
    setStreak(0);
    setBestStreak(0);
  };

  useEffect(() => {
    reset();
  }, [vocabPool]);

  const current = items[index];
  const finished = items.length > 0 && index >= items.length;
  const progressPct = items.length > 0 ? Math.round((index / items.length) * 100) : 0;

  const handleCheck = (e: React.FormEvent) => {
    e.preventDefault();
    if (!current || checked !== null) return;
    const normalizedInput = answer.replace(/\s+/g, ' ').trim().toLowerCase();
    const normalizedTarget = current.word.replace(/\s+/g, ' ').trim().toLowerCase();
    const isOk = normalizedInput === normalizedTarget;
    setChecked(isOk);
    if (isOk) {
      const nextStreak = streak + 1;
      setCorrectCount((c) => c + 1);
      setStreak(nextStreak);
      setBestStreak((b) => Math.max(b, nextStreak));
      setScore((s) => s + 100 + Math.min(nextStreak, 5) * 20);
      playTone(index + 1 >= items.length ? 'finish' : 'correct', soundEnabled);
    } else {
      setStreak(0);
      playTone('wrong', soundEnabled);
    }
  };

  const handleSkip = () => {
    if (!current || checked !== null) return;
    setChecked(false);
    setStreak(0);
    playTone('wrong', soundEnabled);
  };

  return (
    <div className="qz-arena">
      <div className="qz-progress-track">
        <div className="qz-progress-fill" style={{ width: `${finished ? 100 : progressPct}%` }} />
      </div>

      <div className="qz-hud">
        <button type="button" className="theory-back-btn" onClick={onExit}>
          ← Thoát
        </button>
        <div className="qz-hud-pills">
          <span className="qz-pill">Từ {Math.min(index + 1, items.length)}/{items.length}</span>
          <span className="qz-pill qz-pill-streak">🔥 {streak}x</span>
          <span className="qz-pill qz-pill-score">⭐ {score}</span>
          <button type="button" className="qz-sound-btn" onClick={onToggleSound}>
            {soundEnabled ? '🔊' : '🔇'}
          </button>
        </div>
      </div>

      {finished ? (
        <QuizSummaryCard
          title="Hoàn thành Nhớ từ theo nghĩa!"
          score={score}
          correctCount={correctCount}
          totalCount={items.length}
          bestStreak={bestStreak}
          onReplay={reset}
          onExit={onExit}
        />
      ) : current ? (
        <form onSubmit={handleCheck}>
          <div className="qz-question-box">
            <span className="badge" style={{ marginBottom: 8 }}>{current.topicTitle}</span>
            <p className="qz-question-prompt">{current.meaning}</p>

            {/* Ô chữ trực quan */}
            <div className="qz-letter-slots" aria-label="Gợi ý số ký tự">
              {current.word.split('').map((ch, idx) => (
                <span key={idx} className={`qz-letter-slot ${ch === ' ' ? 'space' : ''}`}>
                  {checked !== null ? ch : idx === 0 ? ch : ch === ' ' ? '' : '_'}
                </span>
              ))}
            </div>
          </div>

          <div className="form-field" style={{ marginTop: 14 }}>
            <input
              value={answer}
              disabled={checked !== null}
              onChange={(e) => setAnswer(e.target.value)}
              placeholder="Gõ từ tiếng Anh tương ứng..."
              style={{ fontSize: 16, padding: '12px 14px', textAlign: 'center', fontWeight: 600 }}
              autoFocus
            />
          </div>

          {checked !== null && (
            <div>
              <div className={`qz-feedback-banner ${checked ? 'ok' : 'bad'}`}>
                <div>
                  <strong>
                    {checked ? `Chính xác! ${current.word}` : `Chưa đúng — Đáp án: ${current.word}`}
                  </strong>
                </div>
                <button
                  type="button"
                  className="btn btn-primary"
                  onClick={() => {
                    setIndex((i) => i + 1);
                    setAnswer('');
                    setChecked(null);
                  }}
                >
                  {index + 1 >= items.length ? 'Xem kết quả →' : 'Từ tiếp theo →'}
                </button>
              </div>
              <TutorExplanationBox
                tutor={buildVocabTutorExplanation({
                  word: current.word,
                  meaning: current.meaning,
                  topicTitle: current.topicTitle,
                })}
              />
            </div>
          )}

          {checked === null && (
            <div style={{ display: 'flex', justifyContent: 'center', gap: 10 }}>
              <button type="submit" className="btn btn-primary" disabled={!answer.trim()}>
                Kiểm tra đáp án
              </button>
              <button type="button" className="btn" onClick={handleSkip}>
                Xem đáp án
              </button>
            </div>
          )}
        </form>
      ) : null}
    </div>
  );
};

/* ---------------- 4. THỬ THÁCH 60 GIÂY (QUIZIZZ SPEED MODE) ---------------- */
const SpeedQuizGame: React.FC<{
  vocabPool: VocabCardItem[];
  grammarPool: QuizItem[];
} & GamePropsBase> = ({ vocabPool, grammarPool, soundEnabled, onToggleSound, onExit }) => {
  const mixedQuestions: QuizItem[] = useMemo(() => {
    const vocabQuizzes: QuizItem[] = [];
    if (vocabPool.length >= 2) {
      vocabPool.forEach((v, idx) => {
        const distractors = shuffle(vocabPool.filter((other) => other.id !== v.id)).slice(0, 3);
        const choices = shuffle([
          { text: v.meaning, isCorrect: true },
          ...distractors.map((d) => ({ text: d.meaning, isCorrect: false })),
        ]);
        const keys = ['A', 'B', 'C', 'D'];
        const options = choices.map((c, i) => ({ key: keys[i], text: c.text }));
        const correctKey = keys[choices.findIndex((c) => c.isCorrect)];
        vocabQuizzes.push({
          id: `sq-v-${idx}`,
          prompt: `Nghĩa của từ "${v.word}" là gì?`,
          options,
          correctKey,
          explanation: `${v.word}: ${v.meaning}`,
        });
      });
    }
    return shuffle([...vocabQuizzes, ...grammarPool]);
  }, [vocabPool, grammarPool]);

  const [timeLeft, setTimeLeft] = useState(60);
  const [cursor, setCursor] = useState(0);
  const [correctCount, setCorrectCount] = useState(0);
  const [score, setScore] = useState(0);
  const [streak, setStreak] = useState(0);
  const [bestStreak, setBestStreak] = useState(0);
  const [flashState, setFlashState] = useState<{ picked: string; ok: boolean } | null>(null);

  useEffect(() => {
    if (timeLeft <= 0) {
      playTone('finish', soundEnabled);
      return;
    }
    const timer = setInterval(() => {
      setTimeLeft((t) => Math.max(0, t - 1));
    }, 1000);
    return () => clearInterval(timer);
  }, [timeLeft]);

  const restart = () => {
    setTimeLeft(60);
    setCursor(0);
    setCorrectCount(0);
    setScore(0);
    setStreak(0);
    setBestStreak(0);
    setFlashState(null);
  };

  const current =
    mixedQuestions.length > 0 ? mixedQuestions[cursor % mixedQuestions.length] : null;

  const handlePick = (key: string) => {
    if (!current || timeLeft <= 0 || flashState) return;
    const isOk = key === current.correctKey;
    setFlashState({ picked: key, ok: isOk });
    if (isOk) {
      const nextStreak = streak + 1;
      setCorrectCount((c) => c + 1);
      setStreak(nextStreak);
      setBestStreak((b) => Math.max(b, nextStreak));
      setScore((s) => s + 100 + Math.min(nextStreak, 5) * 25);
      playTone('correct', soundEnabled);
    } else {
      setStreak(0);
      playTone('wrong', soundEnabled);
    }
    setTimeout(() => {
      setFlashState(null);
      setCursor((c) => c + 1);
    }, 320);
  };

  const timePct = Math.round((timeLeft / 60) * 100);

  return (
    <div className="qz-arena">
      <div className="qz-progress-track">
        <div
          className={`qz-progress-fill ${timeLeft <= 15 ? 'danger' : ''}`}
          style={{ width: `${timePct}%` }}
        />
      </div>

      <div className="qz-hud">
        <button type="button" className="theory-back-btn" onClick={onExit}>
          ← Thoát
        </button>
        <div className="qz-hud-pills">
          <span className="qz-pill">Đã trả lời: {cursor}</span>
          <span className="qz-pill qz-pill-streak">🔥 {streak}x</span>
          <span className="qz-pill qz-pill-score">⭐ {score}</span>
          <span className={`qz-pill ${timeLeft <= 10 ? 'qz-pill-danger' : ''}`}>⏱ {timeLeft}s</span>
          <button type="button" className="qz-sound-btn" onClick={onToggleSound}>
            {soundEnabled ? '🔊' : '🔇'}
          </button>
        </div>
      </div>

      {timeLeft <= 0 ? (
        <QuizSummaryCard
          title="Hết giờ — Thử thách 60 giây!"
          score={score}
          correctCount={correctCount}
          totalCount={Math.max(1, cursor)}
          bestStreak={bestStreak}
          onReplay={restart}
          onExit={onExit}
        />
      ) : current ? (
        <div>
          <div className="qz-question-box">
            <p className="qz-question-prompt">{current.prompt}</p>
          </div>

          <div className="qz-tile-grid">
            {current.options.map((opt, idx) => {
              let stateCls = '';
              if (flashState) {
                if (opt.key === current.correctKey) stateCls = 'qz-tile-correct';
                else if (opt.key === flashState.picked) stateCls = 'qz-tile-wrong';
                else stateCls = 'qz-tile-dimmed';
              }
              return (
                <button
                  key={opt.key}
                  type="button"
                  className={`qz-tile qz-color-${idx % 4} ${stateCls}`}
                  onClick={() => handlePick(opt.key)}
                >
                  <span className="qz-tile-key">{opt.key}</span>
                  <span className="qz-tile-text">{opt.text}</span>
                </button>
              );
            })}
          </div>
        </div>
      ) : (
        <p style={{ color: 'var(--text-secondary)' }}>Chưa có đủ dữ liệu cho chủ đề đã chọn.</p>
      )}
    </div>
  );
};
