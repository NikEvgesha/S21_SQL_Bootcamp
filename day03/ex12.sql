INSERT INTO person_order (id, person_id, menu_id, order_Date)
SELECT 	generate_series(MAX(id) + 1, MAX(id) + (SELECT COUNT(*) FROM person)) as id,
	 	generate_series(1, (SELECT COUNT(*) FROM person)) as person_id,
		(SELECT menu.id
		FROM menu
		WHERE pizza_name = 'greek pizza'
		) as menu_id,
		'2022-02-25' as order_date
FROM person_order