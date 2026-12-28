import * as albumRepository from "../repositories/album.repository.js";
import HTTPError from "../errorhandling/HTTPError.js";

// Collects everything the album page needs into one object:
// { id, title, release_year, artist, label, genres: [...], tracks: [...], copies: [...] }
export async function getAlbumById(id) {
  const albumId = Number(id);
  if (!Number.isInteger(albumId) || albumId < 1) {
    throw new HTTPError(400, "Album-id skal være et positivt heltal");
  }

  const album = await albumRepository.getAlbumById(albumId);
  if (!album) {
    throw new HTTPError(404, "Albummet blev ikke fundet");
  }

  album.genres = await albumRepository.getGenresByAlbumId(albumId);
  album.tracks = await albumRepository.getTracksByAlbumId(albumId);
  album.copies = await albumRepository.getCopiesByAlbumId(albumId);
  return album;
}

// GET /albums?search=...&format=...  (both are optional)
// The frontend sends the format as "Vinyl" or "CD", the database stores "vinyl" and "cd"
export async function getAlbums(query) {
  const search = String(query.search ?? "").trim();
  const format = String(query.format ?? "").toLowerCase();
  return albumRepository.getAlbums(search, format);
}
