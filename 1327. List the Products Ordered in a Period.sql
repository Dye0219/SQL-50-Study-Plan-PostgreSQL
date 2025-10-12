WITH total_unit AS (
    SELECT product_id, SUM(unit) AS unit
    FROM orders
    WHERE TO_CHAR(order_date, 'YYYY-MM') = '2020-02'
    GROUP BY product_id  
)

SELECT p.product_name, t.unit 
FROM products AS p
INNER JOIN total_unit AS t ON p.product_id = t.product_id
AND unit >= 100;