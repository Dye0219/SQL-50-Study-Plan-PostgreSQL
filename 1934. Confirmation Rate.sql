SELECT s.user_id, ROUND(COUNT(CASE WHEN action = 'confirmed' THEN 1 ELSE NULL END)::NUMERIC/COUNT(*),2) AS confirmation_rate
FROM signups AS s
LEFT JOIN confirmations AS c ON s.user_id = c.user_id
GROUP BY s.user_id;