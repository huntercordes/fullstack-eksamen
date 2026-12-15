import Button from "./Button";

function formatDate(value) {
  if (!value) return "–";
  return new Date(value)
    .toLocaleDateString("da-DK", { day: "numeric", month: "short", year: "numeric" })
    .replace(/(\p{L})\./u, "$1"); // "28. okt. 2026" → "28. okt 2026"
}

export default function AlbumTable({ albums, currentUserId, onLoan, onReturn }) {
  return (
    <div className="w-full overflow-x-auto">
      <table className="w-full min-w-[840px] text-left text-[15px]">
        <thead>
          <tr className="border-b border-(color:--color-border-default) text-(color:--color-text-muted)">
            <th className="w-[200px] py-3.5 font-medium">Plade</th>
            <th className="w-[170px] py-3.5 font-medium">Kunstner</th>
            <th className="w-[150px] py-3.5 font-medium">Format</th>
            <th className="w-[170px] py-3.5 font-medium">Sidst lånt</th>
            <th className="py-3.5">
              <span className="sr-only">Handling</span>
            </th>
          </tr>
        </thead>
        <tbody className="text-(color:--color-text-primary)">
          {albums.map((album) => (
            <tr key={album.id} className="border-b border-(color:--color-border-default)">
              <td className="py-3.5 font-medium">{album.name}</td>
              <td className="py-3.5">{album.artist}</td>
              <td className="py-3.5">{album.format}</td>
              <td className="py-3.5">{formatDate(album.lastLoaned)}</td>
              <td className="py-2 text-right">
                {album.loanedBy == null ? (
                  <Button size="sm" className="w-24" onClick={() => onLoan(album.id)}>
                    Lån
                  </Button>
                ) : album.loanedBy === currentUserId ? (
                  <Button
                    size="sm"
                    variant="outline"
                    className="w-24"
                    onClick={() => onReturn(album.id)}
                  >
                    Aflever
                  </Button>
                ) : (
                  <Button size="sm" variant="outline" className="w-24" disabled>
                    Udlånt
                  </Button>
                )}
              </td>
            </tr>
          ))}
        </tbody>
      </table>
    </div>
  );
}