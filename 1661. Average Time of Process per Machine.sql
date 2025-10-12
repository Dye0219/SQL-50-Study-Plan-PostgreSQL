SELECT a1.machine_id, ROUND(CAST(AVG(a2.timestamp - a1.timestamp) AS NUMERIC),3) AS processing_time
FROM activity AS a1
INNER JOIN activity AS a2 ON a1.machine_id = a2.machine_id 
WHERE a1.activity_type = 'start' AND a2.activity_type = 'end'
GROUP BY a1.machine_id;