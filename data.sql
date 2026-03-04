INSERT INTO Theatre (theatre_name, city, address)
VALUES
('PVR Nexus', 'Bangalore', 'Koramangala'),
('INOX Forum', 'Bangalore', 'Forum Mall');

INSERT INTO Screen (theatre_id, screen_name, total_seats)
VALUES
(1, 'Screen 1', 150),
(1, 'Screen 2', 120),
(2, 'Screen 1', 180);

INSERT INTO Movie (movie_name, language, duration_minutes, certificate)
VALUES
('Dasara', 'Telugu', 150, 'U/A'),
('Kisi Ka Bhai Kisi Ki Jaan', 'Hindi', 140, 'U/A'),
('Tu Jhoothi Main Makkar', 'Hindi', 135, 'U/A'),
('Avatar: The Way of Water', 'English', 190, 'U/A');

INSERT INTO Shows (movie_id, screen_id, show_date, show_time)
VALUES
(1, 1, '2023-05-25', '12:15:00'),
(2, 1, '2023-05-25', '04:10:00'),
(2, 1, '2023-05-25', '07:20:00'),
(3, 2, '2023-05-25', '05:15:00'),
(4, 2, '2023-05-25', '01:20:00');
