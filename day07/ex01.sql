SELECT person.name,
		COUNT(person.name) as count_of_visits
FROM person_visits
INNER JOIN person on person.id = person_id
GROUP BY person.name
ORDER BY count_of_visits DESC, person.name
LIMIT 4;