-- Вывести для каждого заказа имя заказчика, номер телефона, имя курьера и номер телефона курьера (для связи)

SELECT
    o.ORDER_ID,
	c.NAME,
    c.PHONE_NO AS client_phone,
    co.PHONE_NO AS courier_phone,
    co.NAME AS courier_name
FROM
    proj."order" AS o
JOIN
    proj."client" AS c ON o.CLIENT_ID = c.CLIENT_ID
JOIN
    proj."courier" AS co ON o.COURIER_ID = co.COURIER_ID;