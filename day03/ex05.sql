SELECT DISTINCT pizzeria.name as pizzeria_name
FROM person_visits
INNER JOIN pizzeria ON pizzeria_id = pizzeria.id
INNER JOIN person ON person_id = person.id
WHERE person.name = 'Andrey' 
AND pizzeria_id NOT IN (
    SELECT DISTINCT pizzeria.id
    FROM person_order
    INNER JOIN menu ON menu_id = menu.id
    INNER JOIN pizzeria ON pizzeria_id = pizzeria.id
    INNER JOIN person ON person_id = person.id
    WHERE person.name = 'Andrey'    
)
ORDER BY 1