INSERT INTO person_order (id, person_id, menu_id, order_date)
VALUES ((SELECT MAX(person_visits.id) + 1
            FROM person_visits),
		(SELECT person.id
			FROM person
			WHERE name = 'Denis'),
        (SELECT menu.id
            FROM menu
            WHERE pizza_name = 'sicilian pizza'),
        '2022-02-24'),
		((SELECT MAX(person_visits.id) + 2
            FROM person_visits),
		(SELECT person.id
			FROM person
			WHERE name = 'Irina'),
        (SELECT menu.id
            FROM menu
            WHERE pizza_name = 'sicilian pizza'),
        '2022-02-24')
		

		