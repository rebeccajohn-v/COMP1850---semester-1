--E1

SELECT ROUND(AVG(delivery_fee),2) FROM orders;

--E2

SELECT COUNT(*) FROM customers WHERE phone IS NULL;

--E3

SELECT cuisine, COUNT(*) GROUP BY cuisine;

--E4

SELECT COUNT(*) FROM orders WHERE driver_id IS NULL;

--E5

