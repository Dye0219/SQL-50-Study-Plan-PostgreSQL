SELECT activity_date AS day, COUNT(DISTINCT user_id) AS active_users 
FROM activity
WHERE activity_date BETWEEN '2019-07-27'::DATE - INTERVAL '29 day' AND '2019-07-27'
GROUP BY day;