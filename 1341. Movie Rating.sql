WITH users AS (
    SELECT u.name, COUNT(*) AS count
    FROM MovieRating AS mr
    INNER JOIN Users AS u ON mr.user_id = u.user_id
    GROUP BY u.name
    ORDER BY count DESC, u.name ASC
    LIMIT 1
),

movies AS (
    SELECT m.title, AVG(mr.rating) AS avg_rating
    FROM Movies AS m
    INNER JOIN MovieRating AS mr ON m.movie_id = mr.movie_id
    WHERE TO_CHAR(created_at, 'YYYY-MM') = '2020-02'
    GROUP BY m.title
    ORDER BY avg_rating DESC, m.title ASC
    LIMIT 1  
)

SELECT name AS results
FROM users
UNION ALL
SELECT title
FROM movies;