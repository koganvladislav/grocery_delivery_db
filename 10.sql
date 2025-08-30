-- Вывести среднюю цену продуктов по категориям, с точностью до 2 знаков после запятой по возрастанию цены.

SELECT CATEGORY, ROUND(AVG(PRICE), 2) AS avg_price FROM proj."product"
  GROUP BY CATEGORY
  ORDER BY avg_price;