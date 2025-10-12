WITH date_per_day AS (
    SELECT visited_on, SUM(amount) AS amount
    FROM customer 
    GROUP BY visited_on
)

SELECT visited_on,
SUM(amount) OVER(ORDER BY visited_on ASC ROWS BETWEEN 6 PRECEDING AND CURRENT ROW) AS amount,
ROUND(AVG(amount) OVER(ORDER BY visited_on ASC ROWS BETWEEN 6 PRECEDING AND CURRENT ROW),2) AS average_amount  
FROM date_per_day
ORDER BY visited_on ASC
OFFSET 6;