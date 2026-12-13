import { useEffect, useState } from "react";
import { Link } from "react-router";
import EmptyState from "../components/EmptyState";

// ---------- Midlertidige testdata – skiftes ud med API-kald, når backend er klar ----------
const MOCK_USER = {
  name: "Luna Jensen",
  email: "luna.jensen@mail.dk",
  phone: "+45 22 33 44 55",
};

const MOCK_LOANS = [
  { id: 1, albumId: 1, title: "Lemonade", owner: "Louis", loanDate: "2026-12-04", dueDate: "2027-01-03", extended: false },
  { id: 2, albumId: 2, title: "To pimp a butterfly", owner: "Alberte", loanDate: "2026-11-20", dueDate: "2026-12-20", extended: true },
  { id: 3, albumId: 3, title: "Rumours", owner: "Mads", loanDate: "2026-10-29", dueDate: "2026-11-28", extended: false },
];

const MAX_LOANS = 5;

// ---------- Datoer ----------
const MONTHS = ["jan", "feb", "mar", "apr", "maj", "jun", "jul", "aug", "sep", "okt", "nov", "dec"];

function parseDate(iso) {
  const [year, month, day] = iso.split("-").map(Number);
  return { year, month, day };
}

// "2026-12-04" -> "4. dec 2026"
function formatDate(iso) {
  const { year, month, day } = parseDate(iso);
  return `${day}. ${MONTHS[month - 1]} ${year}`;
}

// "2026-11-28" -> "28. nov"
function formatShortDate(iso) {
  const { month, day } = parseDate(iso);
  return `${day}. ${MONTHS[month - 1]}`;
}

// Lægger én måned til (3. jan -> 3. feb, 31. jan -> 28. feb)
function addOneMonth(iso) {
  const { year, month, day } = parseDate(iso);
  const lastDayOfNextMonth = new Date(Date.UTC(year, month + 1, 0)).getUTCDate();
  const next = new Date(Date.UTC(year, month, Math.min(day, lastDayOfNextMonth)));
  return next.toISOString().slice(0, 10);
}

function todayIso() {
  const today = new Date();
  const month = String(today.getMonth() + 1).padStart(2, "0");
  const day = String(today.getDate()).padStart(2, "0");
  return `${today.getFullYear()}-${month}-${day}`;
}

function isOverdue(loan) {
  return loan.dueDate < todayIso();
}

function getInitials(name) {
  return name
    .split(" ")
    .map((part) => part[0])
    .join("")
    .toUpperCase();
}

// ---------- Knapper (design system: Knap, Primær/Sekundær) ----------
const buttonBase =
  "inline-flex items-center justify-center px-(--space-lg) py-(--space-sm) rounded-sm text-sm font-medium transition-colors disabled:cursor-not-allowed";
const buttonPrimary = `${buttonBase} bg-(--button-bg-primary) text-(--button-text-inverse) hover:bg-brown-700 disabled:bg-inkblack-300`;
const buttonSecondary = `${buttonBase} border border-inkblack-300 bg-(--button-bg-page) text-(--color-text-primary) hover:bg-(--color-bg-surface) disabled:border-inkblack-200 disabled:text-inkblack-400 disabled:hover:bg-(--button-bg-page)`;

// ---------- Siden ----------
export default function ProfilePage() {
  const [loans, setLoans] = useState(MOCK_LOANS);
  const [loanToReturn, setLoanToReturn] = useState(null);
  const [message, setMessage] = useState(null); // { type: "success" | "error", text: "..." }

  function handleExtend(loan) {
    if (loan.extended) {
      setMessage({ type: "error", text: "Dette lån er allerede forlænget én gang og kan ikke forlænges igen." });
      return;
    }

    const newDueDate = addOneMonth(loan.dueDate);
    setLoans((prev) => prev.map((l) => (l.id === loan.id ? { ...l, dueDate: newDueDate, extended: true } : l)));
    setMessage({ type: "success", text: `Lånet er forlænget. Ny afleveringsdato er ${formatDate(newDueDate)}.` });
  }

  function handleConfirmReturn() {
    const wasOverdue = isOverdue(loanToReturn);
    setLoans((prev) => prev.filter((l) => l.id !== loanToReturn.id));
    setLoanToReturn(null);
    setMessage({
      type: "success",
      text: wasOverdue ? "Pladen er afleveret." : "Pladen er afleveret. Tak fordi du afleverede til tiden!",
    });
  }

  return (
    <main className="max-w-[1280px] mx-auto px-(--space-4xl) py-(--space-3xl) grid gap-(--space-4xl) md:grid-cols-[260px_1fr] items-start">
      <ProfileCard user={MOCK_USER} />

      <section>
        <h1 className="text-[32px] font-bold text-(--color-text-primary) mb-(--space-xl)">Min profil</h1>

        {message && <MessageBanner message={message} onClose={() => setMessage(null)} />}

        <StatCard value={`${loans.length} / ${MAX_LOANS}`} label="Aktive lån" />

        {/* Fane (design system: Faner) */}
        <div className="mt-(--space-lg) border-b border-inkblack-200">
          <span className="inline-block pb-(--space-sm) border-b-2 border-(--color-text-primary) font-medium text-(--color-text-primary)">
            Mine lån ({loans.length})
          </span>
        </div>

        <div className="mt-(--space-xl)">
          {loans.length === 0 ? (
            <EmptyState
              title="Du har ingen lån endnu"
              text="Find en plade i biblioteket"
              linkTo="/"
              linkText="Find en plade"
            />
          ) : (
            <LoanTable loans={loans} onExtend={handleExtend} onReturn={setLoanToReturn} />
          )}
        </div>
      </section>

      {loanToReturn && (
        <ReturnModal loan={loanToReturn} onCancel={() => setLoanToReturn(null)} onConfirm={handleConfirmReturn} />
      )}
    </main>
  );
}

// ---------- Profilkort ----------
function ProfileCard({ user }) {
  return (
    <aside className="rounded-md bg-(--color-bg-secondary-subtle) p-(--space-2xl)">
      <div className="w-20 h-20 rounded-full bg-(--color-bg-avatar) flex items-center justify-center text-2xl font-semibold text-(--color-text-primary)">
        {getInitials(user.name)}
      </div>
      <p className="mt-(--space-md) text-xl font-semibold text-(--color-text-primary)">{user.name}</p>

      <dl className="mt-(--space-md) pt-(--space-md) border-t border-inkblack-200 flex flex-col gap-(--space-md)">
        <div>
          <dt className="text-xs font-medium text-(--color-text-muted)">E-mail</dt>
          <dd className="text-sm text-(--color-text-primary)">{user.email}</dd>
        </div>
        <div>
          <dt className="text-xs font-medium text-(--color-text-muted)">Telefon</dt>
          <dd className="text-sm text-(--color-text-primary)">{user.phone}</dd>
        </div>
      </dl>
    </aside>
  );
}

// ---------- Statistikkort ----------
function StatCard({ value, label }) {
  return (
    <div className="inline-flex flex-col min-w-[200px] rounded-md border border-inkblack-200 px-(--space-xl) py-(--space-lg)">
      <span className="text-[32px] font-bold leading-none text-(--color-text-primary)">{value}</span>
      <span className="mt-(--space-xs) text-sm text-(--color-text-muted)">{label}</span>
    </div>
  );
}

// ---------- Succes-/fejlbesked ----------
function MessageBanner({ message, onClose }) {
  const colors =
    message.type === "success"
      ? "bg-(--color-bg-success) border-green-300"
      : "bg-(--color-bg-danger) border-brown-200";

  return (
    <div
      role="status"
      className={`mb-(--space-lg) flex items-center justify-between gap-(--space-lg) rounded-sm border px-(--space-lg) py-(--space-sm) text-sm text-(--color-text-primary) ${colors}`}
    >
      <span>{message.text}</span>
      <button type="button" onClick={onClose} aria-label="Luk besked" className="text-lg leading-none">
        ×
      </button>
    </div>
  );
}

// ---------- Tabel med lån ----------
function LoanTable({ loans, onExtend, onReturn }) {
  const th = "pb-(--space-sm) text-left text-xs font-medium text-(--color-text-muted)";
  const td = "py-(--space-md) text-sm text-(--color-text-primary)";

  return (
    <table className="w-full border-collapse">
      <thead>
        <tr className="border-b border-inkblack-200">
          <th className={th}>Plade</th>
          <th className={th}>Ejer</th>
          <th className={th}>Lånt</th>
          <th className={th}>Afleveres</th>
          <th className={th}>
            <span className="sr-only">Handlinger</span>
          </th>
        </tr>
      </thead>
      <tbody>
        {loans.map((loan) => {
          const overdue = isOverdue(loan);
          const canExtend = !loan.extended && !overdue;

          return (
            <tr key={loan.id} className="border-b border-inkblack-200">
              <td className={`${td} font-medium`}>
                <Link to={`/albums/${loan.albumId}`} className="hover:underline">
                  {loan.title}
                </Link>
              </td>
              <td className={td}>{loan.owner}</td>
              <td className={td}>{formatDate(loan.loanDate)}</td>
              <td className={td}>
                {overdue ? (
                  <span className="text-(--color-text-danger)">Forfalden {formatShortDate(loan.dueDate)}</span>
                ) : (
                  <>
                    {formatDate(loan.dueDate)}
                    {loan.extended && <span className="ml-(--space-xs) text-(--color-text-muted)">(forlænget)</span>}
                  </>
                )}
              </td>
              <td className={`${td} text-right`}>
                <div className="inline-flex gap-(--space-sm)">
                  <button
                    type="button"
                    onClick={() => onExtend(loan)}
                    disabled={!canExtend}
                    title={loan.extended ? "Lånet er allerede forlænget én gang" : overdue ? "Forfaldne lån kan ikke forlænges" : undefined}
                    className={buttonSecondary}
                  >
                    Forlæng
                  </button>
                  <button type="button" onClick={() => onReturn(loan)} className={buttonPrimary}>
                    Aflever
                  </button>
                </div>
              </td>
            </tr>
          );
        })}
      </tbody>
    </table>
  );
}

// ---------- Modal: Aflever pladen? ----------
function ReturnModal({ loan, onCancel, onConfirm }) {
  // Luk modalen med Escape-tasten
  useEffect(() => {
    function handleKey(event) {
      if (event.key === "Escape") onCancel();
    }
    window.addEventListener("keydown", handleKey);
    return () => window.removeEventListener("keydown", handleKey);
  }, [onCancel]);

  return (
    <div
      role="dialog"
      aria-modal="true"
      aria-labelledby="return-title"
      onClick={onCancel}
      className="fixed inset-0 z-50 flex items-center justify-center bg-inkblack-950/40 p-(--space-lg)"
    >
      <div
        onClick={(event) => event.stopPropagation()}
        className="w-full max-w-[520px] rounded-md bg-(--color-bg-page) p-(--space-3xl)"
      >
        <h2 id="return-title" className="text-xl font-semibold text-(--color-text-primary)">
          Aflever pladen?
        </h2>

        <div className="mt-(--space-xl) rounded-sm bg-(--color-bg-surface) p-(--space-lg) text-sm text-(--color-text-primary) flex flex-col gap-(--space-xs)">
          <p className="text-base font-medium">{loan.title}</p>
          <p>Ejer: {loan.owner}</p>
          <p>Lånt: {formatDate(loan.loanDate)}</p>
          <p>Afleveres: {formatDate(loan.dueDate)}</p>
        </div>

        <p className="mt-(--space-lg) text-sm text-(--color-text-primary)">
          Lånet bliver fjernet fra din profil, og pladen bliver ledig igen.
        </p>

        <div className="mt-(--space-2xl) flex justify-end gap-(--space-md)">
          <button type="button" onClick={onCancel} className={buttonSecondary}>
            Annuller
          </button>
          <button type="button" onClick={onConfirm} className={buttonPrimary}>
            Bekræft aflevering
          </button>
        </div>
      </div>
    </div>
  );
}
