WITH first_order AS (
    SELECT customer_id, MIN(order_date) AS first_date
    FROM delivery 
    GROUP BY customer_id
)

SELECT ROUND(COUNT(*)::NUMERIC/(SELECT COUNT(DISTINCT customer_id) FROM delivery) * 100,2) AS immediate_percentage 
FROM first_order AS f
INNER JOIN delivery AS d ON f.customer_id = d.customer_id 
AND f.first_date = d.customer_pref_delivery_date;