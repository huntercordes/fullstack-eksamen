import { Link } from 'react-router';

export default function Header() {
  return (
    <header className="flex items-center justify-between px-(--space-4xl) py-(--space-2xl) bg-(--header-bg-page) border-b border-(--header-border-default)">
      <Link to="/" className="text-xl font-semibold text-(--header-text-primary)">
        Vinyl Kollektiv
      </Link>

      <Link
        to="/profile"
        aria-label="Min profil"
        className="flex items-center justify-center w-10 h-10 rounded-full bg-(--header-bg-avatar) text-(--header-icon-primary)"
      >
        <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2">
          <circle cx="12" cy="8" r="4" />
          <path d="M4 20c0-4 4-6 8-6s8 2 8 6" />
        </svg>
      </Link>
    </header>
  );
}
