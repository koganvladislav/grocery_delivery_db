-- Вывести количество доставленных заказов для каждого курьера за март

SELECT 
    c.COURIER_ID,
    c.NAME,
    COUNT(DISTINCT o.ORDER_ID) AS TOTAL_ORDERS
FROM 
    proj."courier" AS c
LEFT JOIN 
    proj."order" AS o ON c.COURIER_ID = o.COURIER_ID
WHERE 
    EXTRACT(MONTH FROM o.TIME) = 03
GROUP BY 
    c.COURIER_ID;