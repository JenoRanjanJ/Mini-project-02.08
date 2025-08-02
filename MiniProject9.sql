DROP DATABASE IF EXISTS music_db;
CREATE DATABASE music_db;
USE music_db;

CREATE TABLE artists (
    artist_id INT PRIMARY KEY,
    artist_name VARCHAR(100)
);

CREATE TABLE songs (
    song_id INT PRIMARY KEY,
    song_title VARCHAR(100),
    artist_id INT,
    genre VARCHAR(50),
    FOREIGN KEY (artist_id) REFERENCES artists(artist_id)
);

CREATE TABLE users (
    user_id INT PRIMARY KEY,
    user_name VARCHAR(100)
);

CREATE TABLE play_history (
    play_id INT PRIMARY KEY,
    user_id INT,
    song_id INT,
    play_time DATETIME,
    FOREIGN KEY (user_id) REFERENCES users(user_id),
    FOREIGN KEY (song_id) REFERENCES songs(song_id)
);

INSERT INTO artists VALUES
(1, 'Taylor Swift'),
(2, 'Ed Sheeran');

INSERT INTO songs VALUES
(1, 'Love Story', 1, 'Pop'),
(2, 'Perfect', 2, 'Pop'),
(3, 'Blank Space', 1, 'Pop'),
(4, 'Thinking Out Loud', 2, 'Pop');

INSERT INTO users VALUES
(1, 'Alice'),
(2, 'Bob'),
(3, 'Charlie');

INSERT INTO play_history VALUES
(1, 1, 1, '2025-08-01 10:00:00'),
(2, 1, 3, '2025-08-01 11:00:00'),
(3, 2, 2, '2025-08-01 12:00:00'),
(4, 2, 2, '2025-08-01 13:00:00'),
(5, 2, 4, '2025-08-01 14:00:00'),
(6, 3, 1, '2025-08-01 15:00:00'),
(7, 3, 1, '2025-08-01 16:00:00'),
(8, 3, 1, '2025-08-01 17:00:00');

SELECT u.user_name, s.song_title
FROM play_history p
JOIN users u ON p.user_id = u.user_id
JOIN songs s ON p.song_id = s.song_id;

SELECT s.song_title, COUNT(*) AS play_count
FROM play_history p
JOIN songs s ON p.song_id = s.song_id
GROUP BY s.song_title;

SELECT a.artist_name, COUNT(*) AS total_plays
FROM play_history p
JOIN songs s ON p.song_id = s.song_id
JOIN artists a ON s.artist_id = a.artist_id
GROUP BY a.artist_name
ORDER BY total_plays DESC;

SELECT user_id
FROM (
    SELECT u.user_id, s.artist_id, COUNT(*) AS plays
    FROM play_history p
    JOIN users u ON p.user_id = u.user_id
    JOIN songs s ON p.song_id = s.song_id
    GROUP BY u.user_id, s.artist_id
) AS sub
WHERE plays > 10;

SELECT user_id,
    CASE
        WHEN COUNT(*) <= 5 THEN 'Light'
        WHEN COUNT(*) BETWEEN 6 AND 15 THEN 'Moderate'
        ELSE 'Heavy'
    END AS listener_type
FROM play_history
GROUP BY user_id;

SELECT * FROM songs
WHERE song_title LIKE '%Love%';
