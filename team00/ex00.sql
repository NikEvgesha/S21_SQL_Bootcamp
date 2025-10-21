CREATE TABLE roads(
   point1 VARCHAR NOT NULL,
   point2 VARCHAR NOT NULL,
   cost NUMERIC NOT NULL DEFAULT 0
);


INSERT INTO roads VALUES 
('a', 'b', 10),
('b', 'a', 10),
('b', 'c', 35),
('c', 'b', 35),
('c', 'a', 15),
('a', 'c', 15),
('a', 'd', 20),
('d', 'a', 20),
('d', 'c', 30),
('c', 'd', 30),
('d', 'b', 25),
('b', 'd', 25);


 WITH RECURSIVE tour_variants AS (
    SELECT ARRAY[t1.point1] AS path,
           t1.point1,
           t1.point2,
           t1.cost
    FROM roads t1
    WHERE t1.point1 = 'a'
UNION ALL
    SELECT tour_variants.path || t2.point1 AS path,
           t2.point1, 
           t2.point2,
           tour_variants.cost + t2.cost
    FROM roads t2
    JOIN tour_variants ON t2.point1 = tour_variants.point2 
    WHERE NOT t2.point1 = ANY(tour_variants.path)
), tours AS (
    SELECT cost AS total_cost,
           path || path[1] AS tour
    FROM tour_variants
    WHERE 
       tour_variants.point2 = tour_variants.path[1]
       AND array_length(path, 1) = 4  
  )
SELECT *
FROM tours
WHERE total_cost = (SELECT MIN(total_cost) FROM tours)
ORDER BY 1,2;