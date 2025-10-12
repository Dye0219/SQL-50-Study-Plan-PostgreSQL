WITH three_times AS (
    SELECT
    LAG(num) OVER(ORDER BY id ASC) AS previous_num,
    num AS current_num,
    LEAD(num) OVER(ORDER BY id ASC) AS next_num
    FROM logs
)
SELECT DISTINCT current_num AS ConsecutiveNums 
FROM three_times
WHERE current_num = previous_num AND current_num = next_num