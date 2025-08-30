-- Вывести количество заказов из каждого даркстора

SELECT 
    ds.DARKSTORE_ID,
    ds.ADDRESS,
    COUNT(DISTINCT o.ORDER_ID) AS TOTAL_ORDERS
FROM 
    proj."darkstore" AS ds
LEFT JOIN 
    proj."courier" AS c ON ds.DARKSTORE_ID = c.DARKSTORE_ID
LEFT JOIN 
    proj."order" AS o ON c.COURIER_ID = o.COURIER_ID
GROUP BY 
    ds.DARKSTORE_ID;