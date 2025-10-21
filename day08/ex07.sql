CREATE OR REPLACE FUNCTION func_minimum(arr NUMERIC[]) 
RETURNS numeric AS 
$$ 
SELECT min(i) 
FROM unnest(arr) g(i);
$$ 
LANGUAGE SQL;

SELECT func_minimum(VARIADIC arr => ARRAY[10.0, -1.0, 5.0, 4.4]);