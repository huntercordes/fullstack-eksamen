import { useEffect, useState } from "react";
import { Link, useParams } from "react-router";
import Button from "../components/Button";
import EmptyState from "../components/EmptyState";
import ConfirmLoanModal from "../components/ConfirmLoanModal";
import { getAlbumById } from "../api/albumApi";
import { CURRENT_BORROWER_ID } from "../config";
import { formatDate, formatDuration } from "../utils/format";

// Albumdetalje – /albums/:id
export default function AlbumPage() {
  const { id } = useParams();
  const [album, setAlbum] = useState(null);
  const [error, setError] = useState(null);
  const [copyToLoan, setCopyToLoan] = useState(null); // the copy shown in the loan modal

  // Fetch the album again whenever the id in the URL changes
  useEffect(() => {
    let ignore = false; // an old answer must not overwrite a new one
    getAlbumById(id)
      .then((data) => {
        if (!ignore) {
          setAlbum(data);
          setError(null);
        }
      })
      .catch((err) => {
        if (!ignore) setError(err.message);
      });
    return () => {
      ignore = true;
    };
  }, [id]);

  // After a loan is created, mark that copy as on loan so the button changes right away
  function handleLoaned(loan) {
    setAlbum((prev) => ({
      ...prev,
      copies: prev.copies.map((copy) =>
        copy.id === loan.album_copy_id ? { ...copy, due_date: loan.due_date } : copy
      ),
    }));
  }

  // Still loading when there is neither an album nor an error yet
  if (album === null && error === null) {
    return (
      <main className="max-w-[1280px] mx-auto px-(--space-4xl) py-(--space-3xl)">
        <EmptyState title="Henter pladen..." text="Et øjeblik." />
      </main>
    );
  }

  if (error) {
    return (
      <main className="max-w-[1280px] mx-auto px-(--space-4xl) py-(--space-3xl)">
        <EmptyState title="Noget gik galt" text={error} linkTo="/" linkText="Tilbage til biblioteket" />
      </main>
    );
  }

  // A copy is available when it has no due date (no active loan)
  const availableCopy = album.copies.find((copy) => copy.due_date === null);
  // If every copy is out, show the earliest due date ("YYYY-MM-DD" strings sort correctly)
  const nextDueDate = album.copies.map((copy) => copy.due_date).sort()[0];

  return (
    <main className="max-w-[1280px] mx-auto px-(--space-4xl) py-(--space-3xl)">
      <Link to="/" className="text-sm text-(--back-link-text-muted) hover:underline">
        ← Tilbage til biblioteket
      </Link>

      <h1 className="mt-(--space-lg) text-[32px] font-bold text-(--color-text-primary)">{album.title}</h1>

      <div className="mt-(--space-xl) grid gap-(--space-4xl) md:grid-cols-[260px_1fr] items-start">
        {/* Cover placeholder, as in the wireframe */}
        <div aria-hidden="true" className="aspect-square rounded-md bg-(--color-bg-placeholder)" />

        <div>
          <dl className="grid grid-cols-[max-content_1fr] gap-x-(--space-lg) gap-y-(--space-xs) text-sm text-(--color-text-primary)">
            <dt className="text-(--color-text-muted)">Kunstner</dt>
            <dd>{album.artist}</dd>
            <dt className="text-(--color-text-muted)">Udgivet</dt>
            <dd>{album.release_year ?? "–"}</dd>
            <dt className="text-(--color-text-muted)">Pladeselskab</dt>
            <dd>{album.label ?? "–"}</dd>
            <dt className="text-(--color-text-muted)">Genre</dt>
            <dd>{album.genres.length > 0 ? album.genres.map((genre) => genre.name).join(", ") : "–"}</dd>
            <dt className="text-(--color-text-muted)">Status</dt>
            <dd className="font-semibold">
              {availableCopy ? "Ledig" : nextDueDate ? `Udlånt til ${formatDate(nextDueDate)}` : "Ingen eksemplarer"}
            </dd>
          </dl>

          <h2 className="mt-(--space-3xl) text-lg font-semibold text-(--color-text-primary)">Numre</h2>
          {album.tracks.length === 0 ? (
            <p className="mt-(--space-sm) text-sm text-(--color-text-muted)">Ingen numre registreret.</p>
          ) : (
            <ol className="mt-(--space-sm) sm:columns-2 gap-(--space-4xl) text-sm text-(--color-text-muted)">
              {album.tracks.map((track) => (
                <li key={track.id} className="py-(--space-xs) break-inside-avoid">
                  {track.track_number}. {track.title}
                  <span className="ml-(--space-sm)">{formatDuration(track.duration_sec)}</span>
                </li>
              ))}
            </ol>
          )}

          <div className="mt-(--space-3xl) flex justify-end">
            {availableCopy ? (
              <Button onClick={() => setCopyToLoan(availableCopy)}>Lån pladen</Button>
            ) : (
              <Button variant="outline" disabled>
                {nextDueDate ? `Udlånt til ${formatDate(nextDueDate)}` : "Ingen eksemplarer"}
              </Button>
            )}
          </div>
        </div>
      </div>

      {copyToLoan && (
        <ConfirmLoanModal
          album={album}
          copy={copyToLoan}
          borrowerId={CURRENT_BORROWER_ID}
          onClose={() => setCopyToLoan(null)}
          onLoaned={handleLoaned}
        />
      )}
    </main>
  );
}
