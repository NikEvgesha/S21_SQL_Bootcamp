SELECT DISTINCT  
    name, 
    lastname, 
    type, 
    sum(money) as volume, 
    currency_name, 
    last_rate_to_usd, 
    (sum(money) * last_rate_to_usd) as total_volume_in_usd 
FROM ( 
     
	SELECT DISTINCT 
	        coalesce(u.name, 'not defined') as name, 
	        coalesce(u.lastname, 'not defined') as lastname, 
	        b.type, 
	        b.money, 
	        coalesce(c.name, 'not defined') as currency_name, 
	        coalesce(first_value(c.rate_to_usd) over(partition by c.id order by c.updated desc), 1) as last_rate_to_usd 
	        FROM "user" u 
	        FULL JOIN balance b ON b.user_id = u.id 
	        FULL JOIN currency c ON b.currency_id = c.id 
	) tab 
GROUP BY name,  
         lastname,  
         type,  
         currency_name,  
         last_rate_to_usd 
ORDER BY 1 DESC, 2, 3;
