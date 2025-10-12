WITH p1 AS (
    SELECT product_id, new_price, change_date,
    ROW_NUMBER() OVER(PARTITION BY product_id ORDER BY change_date DESC) AS rank
    FROM products
    WHERE change_date <= '2019-08-16'
)

SELECT p2.product_id, COALESCE(p1.new_price,10) AS price
FROM (SELECT DISTINCT product_id FROM products) AS p2
LEFT JOIN p1 ON p1.product_id = p2.product_id
AND rank = 1
ORDER BY p2.product_id ASC