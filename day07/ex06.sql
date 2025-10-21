SELECT pizzeria.name as name,
		COUNT(*) as count_of_orders,
		round(AVG(price)::numeric,2)::REAL as average_price,
		MAX(price) as max_price,
		MIN(price) as min_price
FROM person_order
INNER JOIN menu on menu.id = menu_id
INNER JOIN pizzeria on pizzeria.id = menu.pizzeria_id
GROUP BY name
ORDER BY name;