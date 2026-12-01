USE techmarket_db;

-- Агрегаттау: COUNT, SUM, AVG, MIN, MAX
SELECT COUNT(*) AS product_count FROM products;
SELECT SUM(total_amount) AS total_order_value FROM orders;
SELECT AVG(total_amount) AS average_order_value FROM orders;
SELECT MIN(price) AS minimum_price FROM products;
SELECT MAX(price) AS maximum_price FROM products;

-- GROUP BY сұраныстары
SELECT city, COUNT(*) AS customer_count
FROM customers GROUP BY city;

SELECT status, COUNT(*) AS order_count
FROM orders GROUP BY status;

SELECT category_id, COUNT(*) AS product_count
FROM products GROUP BY category_id;

SELECT customer_id, SUM(total_amount) AS customer_spending
FROM orders GROUP BY customer_id;

SELECT payment_method, SUM(amount) AS payment_total
FROM payments WHERE payment_status = 'Paid'
GROUP BY payment_method;

-- HAVING: топталған нәтижені сүзу
SELECT customer_id, COUNT(*) AS orders_count
FROM orders GROUP BY customer_id
HAVING COUNT(*) >= 2;

SELECT category_id, AVG(price) AS avg_price
FROM products GROUP BY category_id
HAVING AVG(price) > 100000;

SELECT status, SUM(total_amount) AS amount_total
FROM orders GROUP BY status
HAVING SUM(total_amount) > 200000;

SELECT product_id, SUM(quantity) AS units_sold
FROM order_items GROUP BY product_id
HAVING SUM(quantity) >= 2;

SELECT customer_id, SUM(total_amount) AS spending
FROM orders WHERE order_date >= '2025-08-01'
GROUP BY customer_id
HAVING SUM(total_amount) > 100000;
