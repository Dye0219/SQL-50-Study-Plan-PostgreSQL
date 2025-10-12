SELECT query_name, 
       ROUND(AVG(rating::NUMERIC/position),2) AS quality,
       ROUND((SELECT COUNT(*) 
	          FROM queries AS q2 
			  WHERE q2.query_name = q1.query_name 
			  AND q2.rating < 3)::NUMERIC/COUNT(*) * 100,2) AS poor_query_percentage
FROM queries AS q1
GROUP BY query_name