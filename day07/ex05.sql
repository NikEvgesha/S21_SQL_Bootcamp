SELECT DISTINCT person.name
FROM person_order
INNER JOIN person on person.id = person_id
ORDER BY 1;