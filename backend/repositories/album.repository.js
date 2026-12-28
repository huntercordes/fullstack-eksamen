import pool from "../db.js";

// One album with the names of its artist and label (both are "one" per album, so they can be joined in)
export async function getAlbumById(id) {
  const { rows } = await pool.query(
    `SELECT album.id, album.title, album.release_year,
            artist.name AS artist,
            label.name AS label
     FROM album
     JOIN artist ON artist.id = album.artist_id
     LEFT JOIN label ON label.id = album.label_id
     WHERE album.id = $1`,
    [id]
  );
  return rows[0];
}

// All genres of one album, through the junction table album_genre
export async function getGenresByAlbumId(id) {
  const { rows } = await pool.query(
    `SELECT genre.id, genre.name
     FROM genre
     JOIN album_genre ON album_genre.genre_id = genre.id
     WHERE album_genre.album_id = $1`,
    [id]
  );
  return rows;
}

// All tracks of one album, in the order they are on the record
export async function getTracksByAlbumId(id) {
  const { rows } = await pool.query(
    `SELECT track.id, track.title, track.track_number, track.duration_sec
     FROM track
     WHERE track.album_id = $1
     ORDER BY track.track_number`,
    [id]
  );
  return rows;
}

// All copies of one album. due_date is the due date of the copy's loan,
// or null when the copy is available (LEFT JOIN keeps copies that are not on loan)
export async function getCopiesByAlbumId(id) {
  const { rows } = await pool.query(
    `SELECT album_copy.id, album_copy.format, loan.due_date
     FROM album_copy
     LEFT JOIN loan_item ON loan_item.album_copy_id = album_copy.id
     LEFT JOIN loan ON loan.id = loan_item.loan_id
     WHERE album_copy.album_id = $1
     ORDER BY album_copy.id`,
    [id]
  );
  return rows;
}

// All albums for the front page, sorted by title.
// search: matches the album title or the artist's name ('' = no search)
// format: only albums that have at least one copy in that format ('' = all formats)
// available: true when at least one copy has no loan_item row (= is not on loan)
export async function getAlbums(search, format) {
  const { rows } = await pool.query(
    `SELECT album.id, album.title, album.release_year, artist.name AS artist,
            EXISTS (
              SELECT 1 FROM album_copy
              LEFT JOIN loan_item ON loan_item.album_copy_id = album_copy.id
              WHERE album_copy.album_id = album.id AND loan_item.loan_id IS NULL
            ) AS available
     FROM album
     JOIN artist ON artist.id = album.artist_id
     WHERE ($1::text = '' OR album.title ILIKE '%' || $1 || '%' OR artist.name ILIKE '%' || $1 || '%')
       AND ($2::text = '' OR EXISTS (
             SELECT 1 FROM album_copy
             WHERE album_copy.album_id = album.id AND album_copy.format = $2
           ))
     ORDER BY album.title`,
    [search, format]
  );
  return rows;
}
