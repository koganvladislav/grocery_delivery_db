--Вывести адреса московских складов и относящихся к ним дарксторов

SELECT 
  s.STORAGE_ID,
  s.ADDRESS AS storage_address,
  d.DARKSTORE_ID,
  d.ADDRESS AS darkstore_address 
FROM proj."storage" AS s
LEFT JOIN proj."darkstore" d ON s.STORAGE_ID = d.STORAGE_ID
WHERE s.ADDRESS LIKE 'Moscow%';