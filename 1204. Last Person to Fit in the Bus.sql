WITH running_weight AS (
    SELECT person_name,
    SUM(weight) OVER(ORDER BY turn ASC) AS weight
    FROM queue
)

SELECT person_name
FROM running_weight
WHERE weight <= 1000
ORDER BY weight DESC
LIMIT 1