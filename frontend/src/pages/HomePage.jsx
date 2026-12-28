import { useEffect, useState } from "react";
import SearchField from "../components/SearchField";
import FilterChip from "../components/FilterChip";
import EmptyState from "../components/EmptyState";
import AlbumTable from "../components/AlbumTable";
import { getAlbums } from "../api/albumApi";

// The formats that exist in the database (album_copy.format is 'vinyl' or 'cd')
const FORMATS = ["Alle", "Vinyl", "CD"];

export default function HomePage() {
  const [query, setQuery] = useState("");
  const [format, setFormat] = useState("Alle");
  const [results, setResults] = useState(null); // null = not loaded yet
  const [error, setError] = useState(null);
  const search = query.trim();

  // Fetch the albums again whenever the search text or the format filter changes
  useEffect(() => {
    let ignore = false; // an old answer must not overwrite a new one
    getAlbums({ search, format })
      .then((data) => {
        if (!ignore) {
          setResults(data);
          setError(null);
        }
      })
      .catch(() => {
        if (!ignore) setError("Kunne ikke hente plader fra serveren.");
      });
    return () => {
      ignore = true;
    };
  }, [search, format]);

  const emptyText =
    search !== ""
      ? `Vi kunne ikke finde noget for "${search}". Prøv et andet søgeord eller skift filter.`
      : "Der er ingen plader i dette format endnu.";

  let content;
  if (error) {
    content = <EmptyState title="Noget gik galt" text={error} />;
  } else if (results === null) {
    content = <EmptyState title="Henter plader..." text="Et øjeblik." />;
  } else if (results.length > 0) {
    content = <AlbumTable albums={results} />;
  } else {
    content = <EmptyState title="Ingen resultater" text={emptyText} />;
  }

  return (
    <main className="flex flex-col gap-6 px-(--space-4xl) py-8">
      <h1 className="text-[32px] font-bold text-(color:--color-text-primary)">Bibliotek</h1>

      <div className="flex flex-wrap items-center justify-between gap-4">
        <SearchField value={query} onChange={setQuery} />
        <div className="flex flex-wrap gap-2">
          {FORMATS.map((name) => (
            <FilterChip
              key={name}
              label={name}
              selected={format === name}
              onClick={() => setFormat(name)}
            />
          ))}
        </div>
      </div>

      {content}
    </main>
  );
}
