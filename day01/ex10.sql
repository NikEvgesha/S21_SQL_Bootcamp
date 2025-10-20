SELECT person.name as person_name,
        menu.pizza_name,
        pizzeria.name as pizzeria_name
FROM person_order
INNER JOIN person
    ON person_order.person_id = person.id
INNER JOIN menu
    on person_order.menu_id = menu.id
INNER JOIN pizzeria
    on menu.pizzeria_id = pizzeria.id 
ORDER BY person_name, pizza_name, pizzeria_name;
