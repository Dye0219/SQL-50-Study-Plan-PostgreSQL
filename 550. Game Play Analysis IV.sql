SELECT ROUND(COUNT(*)::NUMERIC/(SELECT COUNT(DISTINCT player_id) FROM activity),2) AS fraction
FROM activity AS a1
WHERE 1 = a1.event_date - 
(SELECT MIN(a2.event_date) FROM activity AS a2 WHERE a2.player_id = a1.player_id);