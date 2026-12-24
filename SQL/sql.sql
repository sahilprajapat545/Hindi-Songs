create database hindi_songs;
use hindi_songs;

SELECT
    singer,
    COUNT(*) AS total_songs
FROM hindi_songs_clean
GROUP BY singer
ORDER BY total_songs DESC
LIMIT 10;

SELECT
    genre,
    COUNT(*) AS total_songs
FROM hindi_songs_clean
GROUP BY genre
ORDER BY total_songs DESC;

SELECT
    (release_year / 10) * 10 AS decade,
    COUNT(*) AS total_songs
FROM hindi_songs_clean
GROUP BY decade
ORDER BY decade;

SELECT
    genre,
    ROUND(AVG(duration_seconds), 2) AS avg_duration
FROM hindi_songs_clean
GROUP BY genre
ORDER BY avg_duration DESC;

SELECT
    music_director,
    COUNT(*) AS total_songs,
    COUNT(DISTINCT album_movie) AS total_albums
FROM hindi_songs_clean
GROUP BY music_director
ORDER BY total_songs DESC;

CREATE OR REPLACE VIEW genre_analytics AS

SELECT
    genre,
    COUNT(*) AS total_songs,
    COUNT(DISTINCT singer) AS unique_singers,
    ROUND(
        AVG(duration_seconds),
        2
    ) AS avg_duration
FROM hindi_songs_clean
GROUP BY genre;

WITH ranked_songs AS (
    SELECT
        song_title,
        singer,
        release_year,
        genre,

        ROW_NUMBER() OVER (
            PARTITION BY singer
            ORDER BY release_year DESC, song_id DESC
        ) AS row_num
    FROM hindi_songs_clean
)
SELECT *
FROM ranked_songs
WHERE row_num <= 5
ORDER BY singer, row_num;

SELECT
    genre,
    COUNT(*) AS total_songs,

    ROUND(
        COUNT(*) * 100.0 /
        SUM(COUNT(*)) OVER (),
        2
    ) AS contribution_percentage

FROM hindi_songs_clean
GROUP BY genre
ORDER BY contribution_percentage DESC;