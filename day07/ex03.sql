WITH 
p_visits as (
	SELECT pizzeria.name,
		COUNT(pizzeria.name) as count,
		'visit' as action_type
	FROM person_visits
	INNER JOIN pizzeria on pizzeria.id = pizzeria_id
	GROUP BY pizzeria.name
	),
p_orders as (
	SELECT pizzeria.name,
			COUNT(pizzeria.name) as count,
			'order' as action_type
	FROM person_order
	INNER JOIN menu on menu_id = menu.id
	INNER JOIN pizzeria on pizzeria.id = pizzeria_id
	GROUP BY pizzeria.name
	)
SELECT pizzeria.name,
	coalesce(p_orders.count, 0) + coalesce(p_visits.count, 0) as total_count
FROM pizzeria
FULL JOIN p_orders on p_orders.name = pizzeria.name
FULL JOIN p_visits on p_visits.name = pizzeria.name
ORDER BY total_count DESC, pizzeria.name;
