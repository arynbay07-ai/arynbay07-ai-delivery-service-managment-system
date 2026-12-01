USE techmarket_db;

-- Top 10 сатылатын тауар (сатылған дана бойынша)
SELECT products.product_name, SUM(order_items.quantity) AS units_sold
FROM order_items JOIN products ON order_items.product_id = products.product_id
JOIN orders ON order_items.order_id = orders.order_id
WHERE orders.status <> 'Cancelled'
GROUP BY products.product_id, products.product_name
ORDER BY units_sold DESC LIMIT 10;

-- Категориялар бойынша түсім
SELECT categories.category_name,
       SUM(order_items.quantity * order_items.unit_price) AS revenue
FROM order_items
JOIN products ON order_items.product_id = products.product_id
JOIN categories ON products.category_id = categories.category_id
JOIN orders ON order_items.order_id = orders.order_id
WHERE orders.status <> 'Cancelled'
GROUP BY categories.category_id, categories.category_name
ORDER BY revenue DESC;

-- Ең белсенді клиенттер
SELECT customers.customer_id, customers.first_name, customers.last_name,
       COUNT(orders.order_id) AS order_count,
       SUM(orders.total_amount) AS total_spent
FROM customers JOIN orders ON customers.customer_id = orders.customer_id
WHERE orders.status <> 'Cancelled'
GROUP BY customers.customer_id, customers.first_name, customers.last_name
ORDER BY order_count DESC, total_spent DESC;

-- Қоры аз тауарлар
SELECT product_name, stock_quantity
FROM products WHERE stock_quantity < 10
ORDER BY stock_quantity;

-- Айлық сатылым динамикасы
SELECT DATE_FORMAT(order_date, '%Y-%m') AS sales_month,
       COUNT(*) AS orders_count,
       SUM(total_amount) AS sales_amount
FROM orders
WHERE status <> 'Cancelled'
GROUP BY DATE_FORMAT(order_date, '%Y-%m')
ORDER BY sales_month;

-- Төленген төлемдер сомасы
SELECT payment_method, SUM(amount) AS paid_amount
FROM payments WHERE payment_status = 'Paid'
GROUP BY payment_method ORDER BY paid_amount DESC;
