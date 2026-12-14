import React from 'react';
import { NavPageId, ThemeMode } from '@/shared/types/app';

interface SidebarProps {
  activePage: NavPageId;
  onSelectPage: (page: NavPageId) => void;
  theme: ThemeMode;
  onToggleTheme: () => void;
}

const NAV_ITEMS: Array<{ id: NavPageId; label: string; icon: string }> = [
  { id: 'dashboard', label: 'Tổng quan', icon: '📊' },
  { id: 'toeic', label: 'TOEIC L&R', icon: '🎧' },
  { id: 'history', label: 'Lịch sử & Tiến độ', icon: '📈' },
  { id: 'settings', label: 'Cài đặt & Dữ liệu', icon: '⚙️' },
];

export const Sidebar: React.FC<SidebarProps> = ({
  activePage,
  onSelectPage,
  theme,
  onToggleTheme,
}) => {
  return (
    <aside className="sidebar" aria-label="Điều hướng chính">
      <div className="sidebar-brand">
        <h1>StudyDesk</h1>
        <p>Học tập &amp; Luyện thi cá nhân</p>
      </div>

      <nav className="sidebar-nav">
        {NAV_ITEMS.map((item) => (
          <button
            key={item.id}
            type="button"
            className={`nav-item ${activePage === item.id ? 'active' : ''}`}
            onClick={() => onSelectPage(item.id)}
          >
            <span aria-hidden="true">{item.icon}</span>
            <span>{item.label}</span>
          </button>
        ))}
      </nav>

      <div className="sidebar-footer">
        <button type="button" className="theme-toggle-btn" onClick={onToggleTheme}>
          <span>Giao diện: {theme === 'light' ? 'Sáng' : 'Tối'}</span>
          <span aria-hidden="true">{theme === 'light' ? '☀️' : '🌙'}</span>
        </button>
      </div>
    </aside>
  );
};
