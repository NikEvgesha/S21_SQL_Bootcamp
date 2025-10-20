WITH dates(missing_date)
    AS (
        SELECT CAST(missing_date AS DATE)
        FROM generate_series(
        '2022-01-01'::date, 
        '2022-01-10', 
        '1 day'
        ) as missing_date
    )
SELECT dates.missing_date
FROM (  SELECT *
        FROM person_visits
        WHERE person_id = 1 or person_id = 2) as pv
RIGHT JOIN dates
    ON dates.missing_date = pv.visit_date
WHERE visit_date IS NULL