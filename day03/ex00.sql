SELECT pizza_name,
        price,
        pizzeria.name as pizzeria_name,
        person_visits.visit_date
FROM menu
JOIN pizzeria ON menu.pizzeria_id = pizzeria.id
JOIN person_visits on person_visits.pizzeria_id = pizzeria.id
WHERE person_visits.person_id IN (
    SELECT id
    FROM person
    WHERE name = 'Kate'
)
AND price BETWEEN 800 and 1000
ORDER BY pizza_name, price, pizzeria_name