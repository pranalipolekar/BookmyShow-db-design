SELECT
    m.movie_name,
    m.language,
    s.show_date,
    s.show_time,
    sc.screen_name
FROM Shows s
JOIN Movie m ON s.movie_id = m.movie_id
JOIN Screen sc ON s.screen_id = sc.screen_id
JOIN Theatre t ON sc.theatre_id = t.theatre_id
WHERE
    t.theatre_id = 1
    AND s.show_date = '2023-05-25'
ORDER BY m.movie_name, s.show_time;