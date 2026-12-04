CREATE TABLE albums(
    id INTEGER PRIMARY KEY,
    name TEXT,
    year TEXT,
    artists_id_fk INTEGER,
    cover TEXT
);

CREATE TABLE artists(id INTEGER PRIMARY KEY, name TEXT);

CREATE TABLE songs(
    id INTEGER PRIMARY KEY,
    name TEXT,
    album_id_fk INTEGER,
    duracion INTEGER
);

CREATE TABLE clients(
    id INTEGER PRIMARY KEY,
    name TEXT,
    email TEXT,
    hashed_password TEXT,
    recomendation INTEGER,
    CONSTRAINT "recomended_client" FOREIGN KEY (recomendation) REFERENCES clients(id) ON DELETE
    SET
        NULL,
        CHECK clients(id) != recomendation
);

CREATE TABLE favorite_song(
    client_id_fk INTEGER,
    song_id_fk INTEGER,
    date TEXT,
    PRIMARY KEY (client_id_fk, song_id_fk)
    -- CONSTRAINT "client_id_fk_constraint" FOREIGN KEY (client_id_fk) REFERENCES clients(id) --
    -- CONSTRAINT "song_id_fk_constraint" FOREIGN KEY (client_id_fk) REFERENCES songs(id) --
);

-- Solo funciona en PostgreSQL --
-- ALTER TABLE favorite_song ADD CONSTRAINT "pk_favorite_song" PRIMARY KEY (client_id_fk, song_id_fk); --
-- ALTER TABLE favorite_song DROP CONSTRAINT "pk_favorite_song"; --
-- ALTER TABLE favorite_song ADD CONSTRAINT "client_id_fk_constraint" FOREIGN KEY (client_id_fk) REFERENCES clients(id); --
CREATE TABLE song_plays (
    id INTEGER PRIMARY KEY,
    song_id_fk INTEGER,
    client_id_fk INTEGER,
    date TEXT
    -- PRIMARY KEY (client_id_fk, song_id_fk, date) --
);

CREATE TABLE playlist(
    id INTEGER PRIMARY KEY,
    name TEXT,
    date TEXT
);

CREATE TABLE clients_playlist(
    client_id_fk INTEGER,
    playlist_id_fk INTEGER,
    PRIMARY KEY (client_id_fk, playlist_id_fk)
);

CREATE TABLE song_playlist(
    song_id_fk INTEGER,
    playlist_id_fk INTEGER,
    PRIMARY KEY (song_id_fk, playlist_id_fk)
);

INSERT INTO
    albums (id, name, year, artists_id_fk, cover)
VALUES
    (
        1,
        'Besos de perro',
        '2002',
        NULL,
        'img/besos de perro.jpg'
    ),
    (2, 'Do it', '2025', 3, 'img/do it.jpeg'),
    (3, 'Made', '2016', 2, 'img/made.jpeg'),
    (
        4,
        'Una semana increible',
        '2024',
        5,
        'img/una semana increible.jpeg'
    ),
    (
        6,
        'Un verano sin ti',
        '2022',
        NULL,
        'img/un verano sin ti.jpeg'
    ),
    (9, 'Tonight', '2011', 2, 'img/tonight.jpeg');

INSERT INTO
    artists (id, name)
VALUES
    (1, 'Jason Mraz'),
    (2, 'BigBang'),
    (3, 'Stray Kids'),
    (4, 'Backstreet Boys'),
    (5, 'La Pantera');

INSERT INTO
    songs (id, name, album_id_fk, duracion)
VALUES
    (1, 'PINKY PROMISE', 4, 122),
    (2, 'Tarot', 6, 237),
    (3, 'Dos Mil 16', 6, 208),
    (4, 'ASHE', 4, 156),
    (5, 'AMORTAL', 4, 167),
    (6, 'NO ES MI VIDA REAL', 4, 129),
    (7, 'Coda Feliz', NULL, 90);

INSERT INTO
    clients (id, name, email, hashed_password)
VALUES
    (1, 'Pablo', 'pablo1daw@gmail.com', 'ahfjkahfks');

INSERT INTO
    favorite_song (client_id_fk, song_id_fk, date)
VALUES
    (1, 7, '2014-06-23');

INSERT INTO
    song_plays (id, song_id_fk, client_id_fk, date)
VALUES
    (1, 7, 1, '2014-06-23'),
    (2, 7, 1, '2014-06-24'),
    (3, 7, 1, '2014-06-25'),
    (4, 7, 1, '2014-06-26'),
    (5, 7, 1, '2014-06-27'),
    (6, 7, 1, '2014-06-28'),
    (7, 7, 1, '2014-06-29'),
    (8, 7, 1, '2014-06-30'),
    (9, 7, 1, '2014-06-31'),
    (10, 7, 1, '2014-07-01'),
    (11, 7, 1, '2014-07-02'),
    (12, 7, 1, '2014-07-03'),
    (13, 7, 1, '2014-07-04'),
    (14, 7, 1, '2014-07-05'),
    (15, 7, 1, '2014-07-06'),
    (16, 7, 1, '2014-07-07'),
    (17, 7, 1, '2014-07-08'),
    (18, 7, 1, '2014-07-09'),
    (19, 7, 1, '2014-07-10'),
    (20, 7, 1, '2014-07-11');

-- Albumes con su artista --
--SELECT artists.name, albums.name, albums.year FROM albums INNER JOIN artists ON albums.artists_id_fk = artists.id;--
-- Todos los albums incluyendo los artistas --
--SELECT albums.id, albums.name, albums.year, artists.name FROM albums LEFT JOIN artists ON albums.artists_id_fk = artists.id;--
-- Artista sin album --
--SELECT artists.id, artists.name FROM artists LEFT JOIN albums ON albums.artists_id_fk = artists.id WHERE albums.artists_id_fk is NULL;--
-- Albums sin artista --
--SELECT albums.id, albums.name, albums.year FROM albums LEFT JOIN artists ON albums.artists_id_fk = artists.id WHERE albums.artists_id_fk is NULL;--
-- Albums con artistas, albums sin artistas, artistas sin albums --
--SELECT albums.id, albums.name, albums.year, artists.id, artists.name FROM albums FULL OUTER JOIN artists ON albums.artists_id_fk = artists.id;--
-- Albums sin artistas y artistas sin albums --
--SELECT albums.id, albums.name, albums.year, artists.id, artists.name FROM albums FULL OUTER JOIN artists ON albums.artists_id_fk = artists.id WHERE albums.artists_id_fk is NULL;--