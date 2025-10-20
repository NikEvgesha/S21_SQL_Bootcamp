SELECT CAST(missing_date AS DATE)
FROM generate_series(
  '2022-01-01'::date, 
  '2022-01-10', 
  '1 day'
) AS missing_date
LEFT JOIN ( SELECT *
            FROM person_visits
            WHERE person_id = 1 or person_id = 2)
ON visit_date = missing_date
WHERE visit_date IS NULL