--Вывести для каждого заказа его сумму, заказчика и дату заказа. Отсортировать в порядке увеличения суммы заказа.

SELECT 
    o.ORDER_ID, 
    c.NAME AS CLIENT_NAME, 
    SUM(p.PRICE * op.AMOUNT) AS ORDER_TOTAL,
	o.TIME
FROM 
    proj."order" AS o
JOIN 
    proj."order-product" AS op ON o.ORDER_ID = op.ORDER_ID
JOIN 
    proj."product" AS p ON op.PRODUCT_ID = p.PRODUCT_ID
JOIN 
    proj."client" AS c ON o.CLIENT_ID = c.CLIENT_ID
GROUP BY 
    o.ORDER_ID, c.NAME
ORDER BY ORDER_TOTAL;