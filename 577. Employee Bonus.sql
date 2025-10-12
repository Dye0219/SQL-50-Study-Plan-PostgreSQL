SELECT e.name, b.bonus
FROM employee AS e
LEFT JOIN bonus AS b ON e.empid = b.empid
WHERE COALESCE(b.bonus,0) < 1000;