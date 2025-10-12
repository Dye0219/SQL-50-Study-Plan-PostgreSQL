SELECT 'Low Salary' AS category, COUNT(*) AS accounts_count 
FROM accounts 
WHERE income < 20000
UNION
SELECT 'Average Salary', COUNT(*)
FROM accounts 
WHERE income BETWEEN 20000 AND 50000
UNION
SELECT 'High Salary', COUNT(*)
FROM accounts 
WHERE income > 50000
ORDER BY accounts_count DESC