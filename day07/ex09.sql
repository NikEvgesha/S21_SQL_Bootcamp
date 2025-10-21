SELECT address,
		round(MAX(age) - (MIN(age)::numeric/MAX(age)), 2)::REAL as formula,
		round(AVG(age),2)::REAL as average,
		CASE WHEN (MAX(age) - (MIN(age)/MAX(age))) > AVG(age) THEN True
		ELSE False
		END
		as comparison
FROM person
GROUP BY address
ORDER BY address;