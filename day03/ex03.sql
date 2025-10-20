WITH female_visits(pizzeria_name) AS (
    SELECT pizzeria.name as pizzeria_name
    FROM person_visits
    INNER JOIN person ON person_id = person.id
    INNER JOIN pizzeria ON pizzeria_id = pizzeria.id
    WHERE gender = 'female'
),
male_visits(pizzeria_name) AS (
    SELECT pizzeria.name as pizzeria_name
    FROM person_visits
    INNER JOIN person ON person_id = person.id
    INNER JOIN pizzeria ON pizzeria_id = pizzeria.id
    WHERE gender = 'male'
)
SELECT *
FROM (
    SELECT *
    FROM female_visits
    EXCEPT ALL (
        SELECT *
        FROM male_visits
    )
)
UNION ALL (
    SELECT *
    FROM male_visits
    EXCEPT ALL (
        SELECT *
        FROM female_visits
    )    
)
ORDER BY 1
