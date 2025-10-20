SELECT person.name as name,
		menu.pizza_name as pizza_name,
		menu.price as price,
		(menu.price - menu.price * discount / 100)::REAL as discount_price,
		pizzeria.name as pizzeria_name
FROM person_order
INNER JOIN person ON person_order.person_id = person.id
INNER JOIN menu ON person_order.menu_id = menu.id
INNER JOIN pizzeria ON menu.pizzeria_id = pizzeria.id
INNER JOIN person_discounts 
	ON person_order.person_id = person_discounts.person_id 
	AND menu.pizzeria_id = person_discounts.pizzeria_id
ORDER BY name, pizza_name;
