WITH duplicate_email AS (
    SELECT id, email, ROW_NUMBER() OVER(PARTITION BY email ORDER BY id ASC) AS rank
    FROM person
)
DELETE FROM person
USING duplicate_email
WHERE duplicate_email.id = person.id AND duplicate_email.rank > 1;

--OR--

DELETE FROM person
WHERE id NOT IN (SELECT MIN(id) FROM person GROUP BY email);