WITH orders(name, gender, pizza_name)
AS (
    SELECT person.name,
            person.gender,
            menu.pizza_name,
            person_order.order_date
    FROM person
    INNER JOIN person_order
        ON person_order.person_id = person.id
    INNER JOIN menu
        ON person_order.menu_id = menu.id
    WHERE gender = 'female' 
)
SELECT orders.name
FROM orders
WHERE orders.pizza_name = 'cheese pizza'
INTERSECT (
    SELECT orders.name
    FROM orders
    WHERE orders.pizza_name = 'pepperoni pizza'
)
ORDER BY 1