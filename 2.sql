
INSERT INTO Albums (title, release_year) VALUES ('Весна 2019', 2019);
INSERT INTO Album_Artists (album_id, artist_id) VALUES (7, 2); 

INSERT INTO Tracks (title, duration, album_id) VALUES 
('Весенний трек', 180, 7),
('Летний хит', 200, 7);

INSERT INTO Artists (name) VALUES ('Монеточка');
INSERT INTO Artist_Genres (artist_id, genre_id) VALUES (7, 2);

INSERT INTO Tracks (title, duration, album_id) VALUES 
('My Love', 240, 1), 
('Мой город', 210, 2);

INSERT INTO Compilations (title, release_year) VALUES ('Хиты 2020', 2020);
INSERT INTO Compilation_Tracks (compilation_id, track_id) VALUES 
(7, 17), 
(7, 18); 


SELECT title, duration 
FROM Tracks 
ORDER BY duration DESC 
LIMIT 1;


SELECT title, duration 
FROM Tracks 
WHERE duration >= 210 
ORDER BY duration DESC;


SELECT title, release_year 
FROM Compilations 
WHERE release_year BETWEEN 2018 AND 2020 
ORDER BY release_year;


SELECT name 
FROM Artists 
WHERE name NOT LIKE '% %';


SELECT title 
FROM Tracks 
WHERE LOWER(title) LIKE '%мой%' OR LOWER(title) LIKE '%my%';


SELECT g.name AS genre_name, COUNT(ag.artist_id) AS artist_count
FROM Genres g
LEFT JOIN Artist_Genres ag ON g.genre_id = ag.genre_id
GROUP BY g.genre_id, g.name
ORDER BY artist_count DESC;


SELECT COUNT(t.track_id) AS track_count
FROM Tracks t
JOIN Albums a ON t.album_id = a.album_id
WHERE a.release_year BETWEEN 2019 AND 2020;


SELECT a.title AS album_title, 
       ROUND(AVG(t.duration), 2) AS avg_duration_seconds,
       ROUND(AVG(t.duration)/60, 2) AS avg_duration_minutes
FROM Albums a
JOIN Tracks t ON a.album_id = t.album_id
GROUP BY a.album_id, a.title
ORDER BY avg_duration_seconds DESC;


SELECT ar.name AS artist_name
FROM Artists ar
WHERE ar.artist_id NOT IN (
    SELECT DISTINCT aa.artist_id
    FROM Album_Artists aa
    JOIN Albums al ON aa.album_id = al.album_id
    WHERE al.release_year = 2020
)
ORDER BY ar.name;


SELECT DISTINCT c.title AS compilation_title, c.release_year
FROM Compilations c
JOIN Compilation_Tracks ct ON c.compilation_id = ct.compilation_id
JOIN Tracks t ON ct.track_id = t.track_id
JOIN Albums a ON t.album_id = a.album_id
JOIN Album