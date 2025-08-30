-- Вывести сумму, потраченную женщинами и мужчинами, а также их соотношение

SELECT 
    c.GENDER,
	  COUNT(c.client_id) AS PEOPLE_AMOUNT,
    SUM(p.PRICE * op.AMOUNT) AS TOTAL_SPENT
FROM 
    proj."order" AS o
JOIN 
    proj."order-product" AS op ON o.ORDER_ID = op.ORDER_ID
JOIN 
    proj."product" AS p ON op.PRODUCT_ID = p.PRODUCT_ID
JOIN 
    proj."client" AS c ON o.CLIENT_ID = c.CLIENT_ID
GROUP BY 
    c.GENDER;