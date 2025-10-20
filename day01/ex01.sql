SELECT object_name
FROM (
    SELECT  pizza_name AS object_name,
            '2' as label
    FROM    menu
    UNION ALL
        SELECT  name,
                '1' as LABEL
        FROM    person
ORDER BY LABEL, object_name);
