(SELECT pizzeria.name,
		COUNT(pizzeria.name) as count,
		'visit' as action_type
FROM person_visits
INNER JOIN pizzeria on pizzeria.id = pizzeria_id
GROUP BY pizzeria.name
ORDER BY count DESC
LIMIT 3)
UNION (
	SELECT pizzeria.name,
			COUNT(pizzeria.name) as count,
			'order' as action_type
	FROM person_order
	INNER JOIN menu on menu_id = menu.id
	INNER JOIN pizzeria on pizzeria.id = pizzeria_id
	GROUP BY pizzeria.name
	ORDER BY count DESC
	LIMIT 3
)
ORDER BY action_type, count DESC

