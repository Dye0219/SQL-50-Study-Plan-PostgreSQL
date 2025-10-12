SELECT unique_id, name
FROM employees AS e
LEFT JOIN employeeuni AS eu ON e.id = eu.id;