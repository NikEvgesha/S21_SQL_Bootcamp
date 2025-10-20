WITH pizza(id, pizza_name, pizzeria_name, price) AS (
    SELECT  pizzeria.id as id,
            menu.pizza_name as pizza_name,
            pizzeria.name as pizzeria_name,
            menu.price as price
    FROM menu
    INNER JOIN pizzeria ON menu.pizzeria_id = pizzeria.id
)
SELECT  p1.pizza_name,
        p1.pizzeria_name as pizzeria_name_1,
        p2.pizzeria_name as pizzeria_name_2,
        p1.price
FROM pizza p1
INNER JOIN pizza p2 
ON p1.pizza_name = p2.pizza_name
AND  p1.price = p2.price
AND p1.pizzeria_name != p2.pizzeria_name
AND p1.id > p2.id