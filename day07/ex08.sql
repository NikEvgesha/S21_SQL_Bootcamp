SELECT person.address,
		pizzeria.name,
		count(*) as count_of_orders
FROM person_order
INNER JOIN menu on person_order.menu_id = menu.id
INNER JOIN pizzeria on menu.pizzeria_id = pizzeria.id
INNER JOIN person on person.id = person_order.person_id
GROUP BY address, pizzeria.name
ORDER BY 1,2;