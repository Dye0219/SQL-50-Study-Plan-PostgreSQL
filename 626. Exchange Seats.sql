SELECT id, 
       CASE WHEN id % 2 = 0 THEN LAG(student) OVER(ORDER BY id ASC) 
            WHEN id % 2 != 0 THEN LEAD(student,1,student) OVER(ORDER BY id ASC)
       END AS student 
FROM seat
ORDER BY id ASC;