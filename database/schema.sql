-- Vinyl collective: database schema
-- Run in pgAdmin: select the database -> Query Tool -> paste -> Execute (F5).
-- Safe to re-run: it drops the tables first and recreates them (all data is lost).

DROP TABLE IF EXISTS reservation, loan_item, loan, album_copy, track, album_genre,
                     album, label, artist, borrower, genre, country CASCADE;

-- 1. Tables without foreign keys
CREATE TABLE country (
  id   serial PRIMARY KEY,
  name varchar(60) NOT NULL UNIQUE
);

CREATE TABLE genre (
  id   serial PRIMARY KEY,
  name varchar(50) NOT NULL UNIQUE
);

CREATE TABLE borrower (
  id       serial PRIMARY KEY,
  username varchar(50) NOT NULL UNIQUE,  -- used to log in
  name     varchar(100) NOT NULL,
  email    varchar(150) NOT NULL UNIQUE,
  phone    varchar(20)
);

-- 2. Catalogue
CREATE TABLE artist (
  id          serial PRIMARY KEY,
  name        varchar(100) NOT NULL,
  country_id  int REFERENCES country(id),
  formed_year smallint
);

CREATE TABLE label (
  id         serial PRIMARY KEY,
  name       varchar(100) NOT NULL UNIQUE,
  country_id int REFERENCES country(id)
);

CREATE TABLE album (
  id           serial PRIMARY KEY,
  title        varchar(150) NOT NULL,
  release_year smallint,
  artist_id    int NOT NULL REFERENCES artist(id),
  label_id     int REFERENCES label(id)
);

CREATE TABLE album_genre (
  album_id int REFERENCES album(id),
  genre_id int REFERENCES genre(id),
  PRIMARY KEY (album_id, genre_id)
);

CREATE TABLE track (
  id           serial PRIMARY KEY,
  album_id     int NOT NULL REFERENCES album(id),
  title        varchar(150) NOT NULL,
  track_number smallint NOT NULL,
  duration_sec int,
  UNIQUE (album_id, track_number)
);

CREATE TABLE album_copy (
  id             serial PRIMARY KEY,
  album_id       int NOT NULL REFERENCES album(id),
  format         varchar(10) NOT NULL CHECK (format IN ('vinyl', 'cd')),
  condition      varchar(20),
  purchase_price numeric(7,2),
  purchase_date  date,
  shelf_location varchar(20)
);

-- 3. Lending
CREATE TABLE loan (
  id          serial PRIMARY KEY,
  borrower_id int NOT NULL REFERENCES borrower(id),
  loan_date   date NOT NULL DEFAULT CURRENT_DATE,
  due_date    date NOT NULL,
  extended    boolean NOT NULL DEFAULT false,
  CHECK (due_date > loan_date)
);

-- A copy is on loan as long as it has a row here. Returning a record deletes the loan,
-- and ON DELETE CASCADE then deletes its loan_item rows automatically.
CREATE TABLE loan_item (
  loan_id       int REFERENCES loan(id) ON DELETE CASCADE,
  album_copy_id int REFERENCES album_copy(id),
  PRIMARY KEY (loan_id, album_copy_id)
);

CREATE TABLE reservation (
  id            serial PRIMARY KEY,
  borrower_id   int NOT NULL REFERENCES borrower(id),
  album_id      int NOT NULL REFERENCES album(id),
  reserved_date date NOT NULL DEFAULT CURRENT_DATE,
  status        varchar(10) NOT NULL DEFAULT 'waiting'
                CHECK (status IN ('waiting', 'fulfilled', 'cancelled'))
);

-- 4. Permissions for the app's own database user (created once with create_user.sql)
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO vinyl_app;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO vinyl_app;