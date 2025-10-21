insert into currency values (100, 'EUR', 0.85, '2022-01-01 13:29');
insert into currency values (100, 'EUR', 0.79, '2022-01-08 13:29');

-- СОЗДАЕМ МАТЕРИАЛИЗАЦИОННЫЕ ПРЕДСТАВЛЕНИЯ чтобы использовать эти же выгрузки (обновить если нужно внутренности) для задания 01
-- получаем итоговый суммарный volume под user_id/type/currency
CREATE MATERIALIZED VIEW 	mv_vol_currency AS (
	 --таблица с объемом у каждого ИД 
	SELECT
		b.user_id AS vol_user_id, 
		b.TYPE AS vol_type, 
		b.currency_id AS vol_currency_id, 
		SUM(b.money) AS volume
	FROM balance b
	GROUP BY b.user_id , b.type, b.currency_id
);

-- псоледний курс валюты по name
CREATE MATERIALIZED VIEW	mv_last_rate AS (
	 --таблица с последним курсом валют
	SELECT 
		c.id AS last_rate_id,
		c.name AS last_rate_name,
		c.rate_to_usd  AS last_rate_to_usdt
	FROM currency c
	WHERE c.updated = (
		SELECT 
			MAX(c2.updated)
		FROM currency c2 
		WHERE c2.id = c.id AND c2.name = c.name
		)
);

-- получаем тоговые перечень name-last_name под каждый тип с привязкой к user_id
CREATE MATERIALIZED VIEW	mv_person_and_type AS (
	SELECT
		COALESCE (u."name", 'not defined') AS name, 
		COALESCE (u.lastname, 'not defined') AS lastname, 
		b."type" AS type, 
		b.user_id  AS pat_user_id
	FROM balance b
	FULL OUTER JOIN "user" u ON u.id = b.user_id
	GROUP BY u."name" , u.lastname , b."type" , b.user_id 
);
 

SELECT 
	name,
	lastname,
	last_rate_name AS currency_name,
	(
		SELECT 
			c.rate_to_usd
		FROM currency c 
		WHERE 
			b.currency_id = c.id 
		ORDER BY ABS(EXTRACT(EPOCH FROM (b.updated - c.updated))) -- ближайшая дата и из прошлого и из будущего
		LIMIT 1
	) * b."money" AS currency_in_usd
FROM balance b 
INNER JOIN mv_last_rate mlr ON b.currency_id = mlr.last_rate_id 
INNER JOIN mv_person_and_type mpat ON b.user_id  = mpat.pat_user_id AND b."type" = mpat."type"
ORDER BY name DESC, lastname, currency_name ;





