-- Вывести заказы клиентов, старше 1990 года

SELECT * FROM proj."order"
WHERE CLIENT_ID IN (
    SELECT CLIENT_ID
    FROM proj."client"
    WHERE BIRTH_DT > '1990-01-01'
);