CREATE VIEW v_price_with_discount AS (
	SELECT	person.name,
			menu.pizza_name,
			menu.price,
			CAST(price - price * 0.1 AS INT) AS discount_price
	FROM person_order 
	INNER JOIN person ON person.id = person_id
	INNER JOIN menu ON menu.id = menu_id
	ORDER BY person.name, menu.pizza_name
);