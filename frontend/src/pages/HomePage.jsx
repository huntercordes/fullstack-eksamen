import { useState } from "react";
import SearchField from "../components/SearchField";
import FilterChip from "../components/FilterChip";
import EmptyState from "../components/EmptyState";
import AlbumTable from "../components/AlbumTable";

// ===== BACKEND: slå til, når backenden er klar (fjern // foran) =====
// import { useEffect } from "react";
// import { getAlbums } from "../api/albumApi";
// ===== SLUT BACKEND =====

// ===== MOCK: midlertidige data (slet hele blokken, når backenden er koblet på) =====
const MOCK_ALBUMS = [
  { id: 1, name: "Rumours", artist: "Fleetwood Mac", format: "Vinyl", lastLoaned: "2026-10-28" },
  { id: 2, name: "Kind of Blue", artist: "Miles Davis", format: "Vinyl", lastLoaned: "2026-08-25" },
  { id: 3, name: "OK Computer", artist: "Radiohead", format: "CD", lastLoaned: "2026-10-20" },
  { id: 4, name: "Discovery", artist: "Daft Punk", format: "CD", lastLoaned: "2026-10-20" },
  { id: 5, name: "The Wall", artist: "Pink Floyd", format: "DVD", lastLoaned: "2026-06-30" },
];
// ===== SLUT MOCK =====

const FORMATS = ["Alle", "Vinyl", "CD", "DVD"];

export default function HomePage() {
  const [query, setQuery] = useState("");
  const [format, setFormat] = useState("Alle");
  const search = query.trim();

  // ===== MOCK: filtrerer lokalt (slet, når backenden er koblet på) =====
  const term = search.toLowerCase();
  const results = MOCK_ALBUMS.filter(
    (album) =>
      (format === "Alle" || album.format === format) &&
      (album.name.toLowerCase().includes(term) ||
        album.artist.toLowerCase().includes(term))
  );
  const loading = false;
  const error = null;
  // ===== SLUT MOCK =====

  // ===== BACKEND: henter fra serveren (fjern // foran alt herunder) =====
  // const [results, setResults] = useState([]);
  // const [loading, setLoading] = useState(true);
  // const [error, setError] = useState(null);
  //
  // useEffect(() => {
  //   let ignore = false; // et gammelt svar må ikke overskrive et nyt
  //   setLoading(true);
  //   getAlbums({ search, format })
  //     .then((data) => {
  //       if (!ignore) {
  //         setResults(data);
  //         setError(null);
  //       }
  //     })
  //     .catch(() => {
  //       if (!ignore) setError("Kunne ikke hente plader fra serveren.");
  //     })
  //     .finally(() => {
  //       if (!ignore) setLoading(false);
  //     });
  //   return () => {
  //     ignore = true;
  //   };
  // }, [search, format]);
  // ===== SLUT BACKEND =====

  const emptyText =
    search !== ""
      ? `Vi kunne ikke finde noget for "${search}". Prøv et andet søgeord eller skift filter.`
      : "Der er ingen plader i dette format endnu.";

  let content;
  if (error) {
    content = <EmptyState title="Noget gik galt" text={error} />;
  } else if (loading) {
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