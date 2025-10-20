WITH idx(id) AS (
    SELECT menu.id
    FROM menu
    EXCEPT (
        SELECT DISTINCT person_order.menu_id
        FROM person_order
    )
)
SELECT  menu.pizza_name,
        menu.price,
        pizzeria.name
FROM menu
JOIN pizzeria ON menu.pizzeria_id = pizzeria.id
RIGHT JOIN idx ON idx.id = menu.id
ORDER BY pizza_name, price