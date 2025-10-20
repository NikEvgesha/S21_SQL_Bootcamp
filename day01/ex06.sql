SELECT DISTINCT order_date AS action_date,
        person.name as person_name
FROM person_order
INNER JOIN person_visits
    ON (person_order.person_id = person_visits.person_id and person_order.order_date = person_visits.visit_date)
INNER JOIN person
    ON person_order.person_id = person.id
ORDER BY action_date, person_name DESC;
