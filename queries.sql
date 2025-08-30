-- 1) Вывести для каждого заказа его сумму, заказчика и дату заказа. Отсортировать в порядке увеличения суммы заказа.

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

-- 2) Вывести клиента, количество заказов каждого клиента и сумма потраченных денег за март. Отсортировать в порядке убывания суммы.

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


-- 3) Вывести количество заказов из каждого даркстора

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


-- 4) Вывести сумму, потраченную женщинами и мужчинами, а также их соотношение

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


-- 5) Вывести количество доставленных заказов для каждого курьера за март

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


-- 6) Вывести заказы клиентов, старше 1990 года

SELECT * FROM proj."order"
WHERE CLIENT_ID IN (
    SELECT CLIENT_ID
    FROM proj."client"
    WHERE BIRTH_DT > '1990-01-01'
);


-- 7) вывести клиентов, у которых было хотя бы 2 заказа.

SELECT 
  o.CLIENT_ID, 
  c.name,
  COUNT(*) AS order_count 
FROM proj."order" AS o
  JOIN proj."client" AS c ON o.CLIENT_ID = c.CLIENT_ID
  GROUP BY o.CLIENT_ID, c.NAME
  HAVING COUNT(*) > 1;


-- 8) Вывести для каждого заказа имя заказчика, номер телефона, имя курьера и номер телефона курьера (для связи)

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


-- 9) Вывести адреса московских складов и относящихся к ним дарксторов

SELECT 
  s.STORAGE_ID,
  s.ADDRESS AS storage_address,
  d.DARKSTORE_ID,
  d.ADDRESS AS darkstore_address 
FROM proj."storage" AS s
LEFT JOIN proj."darkstore" d ON s.STORAGE_ID = d.STORAGE_ID
WHERE s.ADDRESS LIKE 'Moscow%';


-- 10) Вывести среднюю цену продуктов по категориям, с точностью до 2 знаков после запятой по возрастанию цены.

SELECT CATEGORY, ROUND(AVG(PRICE), 2) AS avg_price FROM proj."product"
  GROUP BY CATEGORY
  ORDER BY avg_price;