function formatDate(value) {
  if (!value) return "–";
  return new Date(value)
    .toLocaleDateString("da-DK", { day: "numeric", month: "short", year: "numeric" })
    .replace(/(\p{L})\./u, "$1"); // "28. okt. 2026" → "28. okt 2026"
}

// Bredden på de fire kolonner. Ændr tallet her for at justere afstanden.
const COL = "w-[180px] py-3.5 pr-4";

export default function AlbumTable({ albums }) {
  return (
    <div className="w-full overflow-x-auto">
      <table className="w-full min-w-[720px] text-left text-[15px]">
        <thead>
          <tr className="border-b border-(color:--color-border-default) text-(color:--color-text-muted)">
            <th className={`${COL} font-medium`}>Plade</th>
            <th className={`${COL} font-medium`}>Kunstner</th>
            <th /> {/* tom kolonne, der skubber de to sidste til højre */}
            <th className={`${COL} font-medium`}>Format</th>
            <th className={`${COL} font-medium`}>Sidst lånt</th>
          </tr>
        </thead>
        <tbody className="text-(color:--color-text-primary)">
          {albums.map((album) => (
            <tr key={album.id} className="border-b border-(color:--color-border-default)">
              <td className={`${COL} font-medium`}>{album.name}</td>
              <td className={COL}>{album.artist}</td>
              <td />
              <td className={COL}>{album.format}</td>
              <td className={COL}>{formatDate(album.lastLoaned)}</td>
            </tr>
          ))}
        </tbody>
      </table>
    </div>
  );
}