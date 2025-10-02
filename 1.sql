INSERT INTO Genres (name) VALUES
('Рок'),
('Поп'),
('Хип-хоп'),
('Электроника'),
('Джаз');


INSERT INTO Artists (name) VALUES
('Ной'),
('Земфира'),
('Баста'),
('IC3PEAK'),
('Луна'),
('Майкл Джексон');


INSERT INTO Artist_Genres (artist_id, genre_id) VALUES
(1, 1), 
(2, 1), 
(2, 2), 
(3, 3),
(4, 4), 
(4, 1), 
(5, 2), 
(6, 2), 
(6, 5);


INSERT INTO Albums (title, release_year) VALUES
('Цунами', 2020),
('Венера', 2023),
('Баста 5', 2018),
('Сладкие песни', 2022),
('Thriller', 1982),
('Dangerous', 1991);


INSERT INTO Album_Artists (album_id, artist_id) VALUES
(1, 1), 
(2, 2), 
(3, 3), 
(4, 4), 
(5, 6), 
(6, 6); 


INSERT INTO Tracks (title, duration, album_id) VALUES
('На берегу неба', 240, 1),
('Последний рассвет', 195, 1),
('Без тебя', 210, 1),

('Остаться с тобой', 180, 2),
('Крым', 220, 2),

('Сансара', 245, 3),
('Выпускной', 235, 3),
('Мой друг', 260, 3),

('Сказка', 200, 4),
('Марш', 190, 4),

('Billie Jean', 294, 5),
('Beat It', 258, 5),
('Thriller', 357, 5),

('Black or White', 257, 6),
('Remember the Time', 238, 6),
('Dangerous', 420, 6);


INSERT INTO Compilations (title, release_year) VALUES
('Русский рок 2020-х', 2024),
('Лучшие хип-хоп треки', 2019),
('Электронная волна', 2023),
('Легенды поп-музыки', 2022),
('Золотая коллекция рока', 2021),
('Вечные хиты', 2020);


INSERT INTO Compilation_Tracks (compilation_id, track_id) VALUES
(1, 1), 
(1, 2), 
(1, 4), 
(1, 5),

(2, 6), 
(2, 7), 
(2, 8), 

(3, 9), 
(3, 10), 
(3, 1),  

(4, 11), 
(4, 12), 
(4, 14), 
(4, 4),  

(5, 1), 
(5, 2), 
(5, 4), 

(6, 11), 
(6, 13), 
(6, 14), 
(6, 6); 