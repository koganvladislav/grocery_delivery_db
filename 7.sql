-- вывести клиентов, у которых было хотя бы 2 заказа.

SELECT 
  o.CLIENT_ID, 
  c.name,
  COUNT(*) AS order_count 
FROM proj."order" AS o
  JOIN proj."client" AS c ON o.CLIENT_ID = c.CLIENT_ID
  GROUP BY o.CLIENT_ID, c.NAME
  HAVING COUNT(*) > 1;