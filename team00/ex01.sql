WITH 
	point_name_without_a AS (
        SELECT 
			DISTINCT point1 AS point_name 
		FROM roads
		WHERE point1 !='a'
		ORDER BY point_name),
	variants_all AS 
		(SELECT 
			'a' AS start_point,
			point1,
			point2,
			point3,
			'a' AS finish_point,
			COALESCE ((SELECT cost FROM roads r WHERE r.point1='a' AND list_1.point1=r.point2),0) + 
			COALESCE ((SELECT cost FROM roads r WHERE list_1.point1 = r.point1 AND list_2.point2 = r.point2),0) +
			COALESCE ((SELECT cost FROM roads r WHERE list_2.point2 = r.point1 AND list_3.point3 = r.point2),0) +
			COALESCE ((SELECT cost FROM roads r WHERE list_3.point3 = r.point1 AND r.point2='a'),0) AS total_cost
		FROM point_name_without_a AS list_1(point1)
		    CROSS JOIN (SELECT * FROM point_name_without_a) AS list_2(point2)
		    CROSS JOIN (SELECT * FROM point_name_without_a) AS list_3(point3)
		WHERE 
            list_1.point1 != list_2.point2 
			AND list_2.point2 != list_3.point3 
			AND list_3.point3 != list_1.point1 
		ORDER BY point1, point2, point3
		)	
SELECT 
	total_cost,
	concat('{',start_point, ',', point1, ',', point2, ',', point3, ',', finish_point, '}') AS tour
FROM variants_all
WHERE  
    total_cost = (SELECT min(total_cost) FROM variants_all)
    OR total_cost = (SELECT max(total_cost) FROM variants_all)
ORDER BY total_cost, tour;
