import React, { useEffect, useState } from 'react';
import { Sidebar } from './Sidebar';
import { ExamSessionView, NavPageId, ThemeMode } from '@/shared/types/app';
import { DashboardPage } from '@/modules/dashboard/DashboardPage';
import { ToeicPage } from '@/modules/toeic/ToeicPage';
import { HistoryPage } from '@/modules/history/HistoryPage';
import { SettingsPage } from '@/modules/settings-data/SettingsPage';
import { ExamRunner } from '@/core/components/ExamRunner';
import { ExamReview } from '@/core/components/ExamReview';

export const App: React.FC = () => {
  const [activePage, setActivePage] = useState<NavPageId>('dashboard');
  const [theme, setTheme] = useState<ThemeMode>('light');
  const [activeExam, setActiveExam] = useState<ExamSessionView | null>(null);
  const [reviewExam, setReviewExam] = useState<ExamSessionView | null>(null);
  const [recoveryNotice, setRecoveryNotice] = useState<string | null>(null);

  useEffect(() => {
    window.studyDesk?.settings
      .getAll()
      .then((settings) => {
        if (settings.theme === 'dark' || settings.theme === 'light') {
          setTheme(settings.theme);
        }
      })
      .catch(console.error);

    window.studyDesk?.exam
      .getActiveSession()
      .then((res) => {
        if (res.activeSession) {
          setActiveExam(res.activeSession);
          setRecoveryNotice('Đã khôi phục bài thi đang làm dở trước đó (thời gian tiếp tục tính theo đồng hồ thực).');
        } else if (res.autoSubmittedSession) {
          setReviewExam(res.autoSubmittedSession);
          setRecoveryNotice('Bài thi trước đó đã hết thời gian và được hệ thống tự động nộp.');
        }
      })
      .catch(console.error);
  }, []);

  useEffect(() => {
    document.documentElement.setAttribute('data-theme', theme);
  }, [theme]);

  const handleToggleTheme = () => {
    const next: ThemeMode = theme === 'light' ? 'dark' : 'light';
    setTheme(next);
    window.studyDesk?.settings.update('theme', next).catch(console.error);
  };

  const renderPage = () => {
    if (activeExam) {
      return (
        <ExamRunner
          session={activeExam}
          onSessionUpdated={setActiveExam}
          onCompleted={(completed) => {
            setActiveExam(null);
            setRecoveryNotice(null);
            setReviewExam(completed);
          }}
        />
      );
    }

    if (reviewExam) {
      return (
        <ExamReview
          session={reviewExam}
          onClose={() => {
            setReviewExam(null);
            setRecoveryNotice(null);
          }}
        />
      );
    }

    switch (activePage) {
      case 'dashboard':
        return <DashboardPage onNavigate={setActivePage} onReviewExam={setReviewExam} />;
      case 'toeic':
        return (
          <ToeicPage
            onStartExam={setActiveExam}
            onReviewExam={setReviewExam}
          />
        );
      case 'history':
        return <HistoryPage onReviewExam={setReviewExam} />;
      case 'settings':
        return <SettingsPage theme={theme} onToggleTheme={handleToggleTheme} />;
    }
  };

  return (
    <div className="app-shell">
      <Sidebar
        activePage={activePage}
        onSelectPage={setActivePage}
        theme={theme}
        onToggleTheme={handleToggleTheme}
      />
      <main className="main-content">
        {recoveryNotice && (
          <div className="alert-box info" style={{ marginTop: 0, marginBottom: 16 }}>
            {recoveryNotice}
          </div>
        )}
        {renderPage()}
      </main>
    </div>
  );
};
