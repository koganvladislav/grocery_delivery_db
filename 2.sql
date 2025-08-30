--Вывести клиента, количество заказов каждого клиента и сумма потраченных денег за март. Отсортировать в порядке убывания суммы.

SELECT 
    c.NAME AS CLIENT_NAME, 
    COUNT(DISTINCT o.ORDER_ID) AS TOTAL_ORDERS,
    SUM(p.PRICE * op.AMOUNT) AS TOTAL_SPENT
FROM 
    proj."order" AS o
JOIN 
    proj."order-product" AS op ON o.ORDER_ID = op.ORDER_ID
JOIN 
    proj."product" AS p ON op.PRODUCT_ID = p.PRODUCT_ID
JOIN 
    proj."client" AS c ON o.CLIENT_ID = c.CLIENT_ID
WHERE 
    EXTRACT(MONTH FROM o.TIME) = 03
GROUP BY 
    c.NAME
ORDER BY
    total_spent desc;