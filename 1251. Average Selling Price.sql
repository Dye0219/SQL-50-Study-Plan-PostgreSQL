SELECT p.product_id, 
ROUND(COALESCE(SUM(u.units*p.price)::NUMERIC/SUM(u.units),0),2) AS average_price 
FROM prices AS p
LEFT JOIN unitsSold AS u ON p.product_id = u.product_id 
AND purchase_date BETWEEN start_date AND end_date
GROUP BY p.product_id