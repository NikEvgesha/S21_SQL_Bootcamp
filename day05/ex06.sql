CREATE INDEX idx_1 ON pizzeria(rating);

SET enable_seqscan = off;
EXPLAIN ANALYZE
SELECT
	menu.pizza_name AS pizza_name,
	max(rating) OVER (PARTITION BY rating ORDER BY rating ROWS BETWEEN UNBOUNDED PRECEDING AND UNBOUNDED FOLLOWING) as k
FROM menu
INNER JOIN pizzeria on menu.pizzeria_id = pizzeria.id
ORDER BY 1,2;