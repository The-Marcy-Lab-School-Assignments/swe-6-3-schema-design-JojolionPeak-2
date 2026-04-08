-- schema.sql
-- Schema Design Assignment
--
-- Scenario chosen: [Replace this with the letter and name of your scenario]
--
-- Instructions:
--   1. Write \c to connect to your database.
--   2. Write DROP TABLE IF EXISTS statements in reverse dependency order.
--   3. Write CREATE TABLE statements in dependency order (parent tables first).
--      Use REFERENCES other_table(other_table_id) for every foreign key.
--      Use UNIQUE (col1, col2) on your association table's two foreign key columns.
--   4. Seed each table with at least 3 rows of realistic data.
--   5. Run: psql -f schema.sql  (Mac) or  sudo -u postgres psql -f schema.sql  (WSL)
--      Run it a second time to confirm it runs cleanly.
-- ============================================================
-- Step 1: Connect to your database
-- ============================================================
DROP DATABASE IF EXISTS music_db;
CREATE DATABASE music_db;
\c music_db;

-- ============================================================
-- Step 2: Drop tables in reverse dependency order
-- (most dependent first, so foreign key constraints aren't violated)
-- ============================================================

DROP TABLE IF EXISTS playlist_songs;
DROP TABLE IF EXISTS songs;
DROP TABLE IF EXISTS playlists;
DROP TABLE IF EXISTS artists;
-- ============================================================
-- Step 3: Create tables in dependency order
-- (parent tables first, then tables that reference them)
-- ============================================================
CREATE TABLE artists (
  artist_id SERIAL PRIMARY KEY,
  name TEXT UNIQUE NOT NULL
);

CREATE TABLE playlists (
  playlist_id SERIAL PRIMARY KEY,
  name TEXT UNIQUE NOT NULL
);

CREATE TABLE songs (
  song_id SERIAL PRIMARY KEY,
  name TEXT NOT NULL,
  artist_id INTEGER REFERENCES artists(artist_id)
);

CREATE TABLE playlist_songs (
  playlist_song_id SERIAL PRIMARY KEY,
  playlist_id INTEGER REFERENCES playlists(playlist_id),
  artist_id INTEGER REFERENCES artists(artist_id)
);

-- ============================================================
-- Step 4: Seed each table with at least 3 rows
-- ============================================================

INSERT INTO artists (name) VALUES
  ('Radiohead'),
  ('Tame Impala'),
  ('Arcade Fire');

INSERT INTO playlists (name) VALUES
  ('Chill Vibes'),
  ('Road Trip Bangers'),
  ('Late Night Study');

INSERT INTO songs (name, artist_id) VALUES
  ('Creep', 1),
  ('Karma Police', 1),
  ('Let It Happen', 2),
  ('The Less I Know the Better', 2),
  ('Wake Up', 3),
  ('Rebellion (Lies)', 3);

INSERT INTO playlist_songs (playlist_id, artist_id) VALUES
  (1, 3),
  (2, 1),
  (3, 2);
