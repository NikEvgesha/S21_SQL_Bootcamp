SELECT  menu.pizza_name,
        pizzeria.name,
        menu.price
FROM menu
JOIN pizzeria
    ON pizzeria.id = menu.pizzeria_id
WHERE pizza_name IN ('mushroom pizza', 'pepperoni pizza')
ORDER BY 1, 2