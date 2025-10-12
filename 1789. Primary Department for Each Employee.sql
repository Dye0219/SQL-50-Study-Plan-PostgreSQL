SELECT employee_id, department_id 
FROM employee AS e1
WHERE primary_flag = 'Y' 
OR 1 = (SELECT COUNT(*) FROM employee AS e2 WHERE e2.employee_id = e1.employee_id);