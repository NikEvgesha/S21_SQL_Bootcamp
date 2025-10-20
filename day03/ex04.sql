WITH female_orders(pizzeria_name) AS (
    SELECT DISTINCT pizzeria.name as pizzeria_name
    FROM person_order
    INNER JOIN person ON person_id = person.id
    INNER JOIN menu ON menu_id = menu.id
    INNER JOIN pizzeria ON menu.pizzeria_id = pizzeria.id
    WHERE gender = 'female'
),
male_orders(pizzeria_name) AS (
    SELECT DISTINCT pizzeria.name as pizzeria_name
    FROM person_order
    INNER JOIN person ON person_id = person.id
    INNER JOIN menu ON menu_id = menu.id
    INNER JOIN pizzeria ON menu.pizzeria_id = pizzeria.id
    WHERE gender = 'male'
)
SELECT *
FROM (
    SELECT *
    FROM female_orders
    EXCEPT (
        SELECT *
        FROM male_orders
    )
)
UNION (
    SELECT *
    FROM male_orders
    EXCEPT (
        SELECT *
        FROM female_orders
    )    
)
ORDER BY 1