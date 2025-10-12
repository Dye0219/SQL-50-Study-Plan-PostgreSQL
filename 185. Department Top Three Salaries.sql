WITH salary_rank AS (
    SELECT d.name AS department, e.name AS employee, e.salary,
    DENSE_RANK() OVER(PARTITION BY d.name ORDER BY e.salary DESC) AS rank 
    FROM employee AS e
    INNER JOIN department AS d ON e.departmentId = d.id
)

SELECT department, employee, salary
FROM salary_rank
WHERE rank < 4;