--1. How many restaurants does Leeds Eats have?

SELECT COUNT(*) FROM restaurants AS num_of_restaurants;


--2. What is the most expensive menu item's price? And the cheapest?

SELECT MAX(price) AS max_price FROM menu_items;
SELECT MIN(price) AS min_price FROM menu_items;

--3. What is the average rating of an order? Round it to 2 decimal places
--and name the column sensibly.

SELECT ROUND(AVG(rating),1) AS avg_rating FROM reviews;

--4. How many menu items are vegetarian?

 SELECT COUNT(is_vegetarian) AS veg_count FROM menu_items WHERE is_vegetarian = 1;


--5. What is the total of all delivery fees Leeds Eats has charged?

SELECT ROUND(TOTAL(delivery_fee),2) FROM orders AS total_delivery_fees;

--6. How many orders were placed in November 2026?

--7. SELECT COUNT(*), COUNT(phone) FROM customers; Will the two
--numbers be the same? What does the difference tell you?

--No, COUNT(*) counts the total rows / all rows from customers including null values,
--COUNT(phone) only counts the rows in customers that do not hold null values, ie only the rows that hold values of phone.

--8. Stretch: How many different cuisines are there? 

SELECT COUNT(DISTINCT(cuisine)) FROM restaurants AS no_of_cuisines;



