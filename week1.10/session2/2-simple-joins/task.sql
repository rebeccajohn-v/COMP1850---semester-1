-- How many loyalty account holders are there in each tier? Show the tier and the count.

SELECT tier, COUNT(account_id) FROM loyalty_accounts GROUP BY tier;

-- Show each order's ID next to the name of the restaurant it came from.

SELECT r.name, COUNT(*) AS num_of_orders 
FROM orders o JOIN restaurants r 
ON o.restaurant_id = r.restaurant_id
GROUP BY r.name
ORDER BY num_of_orders DESC;

-- Show each menu item's name next to its restaurant's name.

SELECT m.name AS item_name, r.name AS restaurant_name
FROM menu_items m JOIN restaurants r
ON m.restaurant_id = r.restaurant_id
ORDER BY restaurant_name;

-- Show each loyalty account's tier next to the customer's name.

SELECT c.name, l.tier 
FROM customers c JOIN loyalty_accounts l ON c.customer_id = l.customer_id;

-- List all orders from Italian restaurants, newest first.

SELECT * 
FROM orders o JOIN restaurants r ON o.restaurant_id = r.restaurant_id
WHERE cuisine = 'Italian'
ORDER BY order_time DESC;

-- Show every reward transaction with the reward's name instead of its ID.
SELECT r.name as reward, order_id, l.points_cost
FROM rewards r JOIN reward_transactions l ON r.reward_id = l.reward_id;

-- How many menu items does each restaurant offer? Show the restaurant's name.

SELECT r.name, COUNT(*) AS num_menu_items
FROM menu_items m JOIN restaurants r

-- How many orders has each driver delivered? Show the driver's name, busiest first.

-- Which reward has been used the most? Show its name.

-- Challenge: What is the average rating of reviews for each restaurant? Show the restaurant's name, rounded to 1 decimal place.
