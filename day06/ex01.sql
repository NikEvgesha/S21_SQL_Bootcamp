INSERT INTO person_discounts (id, person_id, pizzeria_id, discount)
SELECT  ROW_NUMBER() OVER (ORDER BY (SELECT NULL)) AS id, 
		person_id,
		pizzeria_id,
		CASE WHEN po.orders_count = 1 THEN 10.5
		WHEN po.orders_count = 2 THEN 22
		ELSE 30
		END as discount
FROM (
	SELECT	person_id,
			pizzeria_id,
			COUNT(*) as orders_count
	FROM person_order
	INNER JOIN menu on person_order.menu_id = menu.id
	INNER JOIN pizzeria on menu.pizzeria_id = pizzeria.id
	GROUP BY person_id, pizzeria_id
	ORDER BY person_id
) as po;