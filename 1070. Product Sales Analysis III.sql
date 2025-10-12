SELECT product_id, year AS first_year, quantity, price
FROM sales AS s1
WHERE year = (SELECT MIN(year) FROM sales AS s2 WHERE s1.product_id = s2.product_id);