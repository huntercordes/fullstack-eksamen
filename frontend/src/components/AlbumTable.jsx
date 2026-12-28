import { Link, useNavigate } from "react-router";
import Button from "./Button";

// The album list on the front page. "Lån" opens the album page, where the loan is confirmed.
export default function AlbumTable({ albums }) {
  const navigate = useNavigate();

  return (
    <div className="w-full overflow-x-auto">
      <table className="w-full min-w-[840px] text-left text-[15px]">
        <thead>
          <tr className="border-b border-(color:--color-border-default) text-(color:--color-text-muted)">
            <th className="w-[280px] py-3.5 font-medium">Plade</th>
            <th className="w-[220px] py-3.5 font-medium">Kunstner</th>
            <th className="w-[120px] py-3.5 font-medium">Udgivet</th>
            <th className="py-3.5">
              <span className="sr-only">Handling</span>
            </th>
          </tr>
        </thead>
        <tbody className="text-(color:--color-text-primary)">
          {albums.map((album) => (
            <tr key={album.id} className="border-b border-(color:--color-border-default)">
              <td className="py-3.5 font-medium">
                <Link to={`/albums/${album.id}`} className="hover:underline">
                  {album.title}
                </Link>
              </td>
              <td className="py-3.5">{album.artist}</td>
              <td className="py-3.5">{album.release_year ?? "–"}</td>
              <td className="py-2 text-right">
                {album.available ? (
                  <Button size="sm" className="w-24" onClick={() => navigate(`/albums/${album.id}`)}>
                    Lån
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
