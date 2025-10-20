SET enable_seqscan = off;
EXPLAIN ANALYZE
SELECT menu.pizza_name,
		pizzeria.name
FROM menu
INNER JOIN pizzeria on menu.pizzeria_id = pizzeria.id;