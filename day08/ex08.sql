CREATE OR REPLACE FUNCTION fnc_fibonacci(pstop bigint default 10) 
	RETURNS TABLE(num bigint) AS 
	$$
	WITH RECURSIVE fibonacci(n1,n2) AS
	(
		SELECT 
			0 AS n1,
			1 AS n2
	UNION ALL
		SELECT n2, n1+n2 
		FROM fibonacci
		WHERE n2 < pstop
	)
	SELECT n1
	FROM fibonacci;
	$$ 
	LANGUAGE SQL;

drop FUNCTION fnc_fibonacci(bigint);

select * from fnc_fibonacci(100);
select * from fnc_fibonacci();