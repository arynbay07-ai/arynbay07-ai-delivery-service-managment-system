USE techmarket_db;

-- 1. Тапсырыс және клиент (INNER JOIN)
SELECT orders.order_id, customers.first_name, customers.last_name, orders.total_amount
FROM orders INNER JOIN customers
ON orders.customer_id = customers.customer_id;

-- 2. Тауар және категория
SELECT products.product_name, categories.category_name
FROM products INNER JOIN categories
ON products.category_id = categories.category_id;

-- 3. Тауар және жеткізуші
SELECT products.product_name, suppliers.supplier_name
FROM products INNER JOIN suppliers
ON products.supplier_id = suppliers.supplier_id;

-- 4. Тапсырыс позициялары, тауар және тапсырыс (3 кесте)
SELECT orders.order_id, products.product_name, order_items.quantity, order_items.unit_price
FROM order_items
INNER JOIN orders ON order_items.order_id = orders.order_id
INNER JOIN products ON order_items.product_id = products.product_id;

-- 5. Клиент, тапсырыс және төлем (3 кесте)
SELECT customers.first_name, orders.order_id, payments.amount, payments.payment_status
FROM customers
INNER JOIN orders ON customers.customer_id = orders.customer_id
INNER JOIN payments ON orders.order_id = payments.order_id;

-- 6. Барлық клиенттер және олардың тапсырыстары (LEFT JOIN)
SELECT customers.customer_id, customers.first_name, orders.order_id
FROM customers LEFT JOIN orders
ON customers.customer_id = orders.customer_id;

-- 7. Барлық категориялар және тауарлары (RIGHT JOIN)
SELECT categories.category_name, products.product_name
FROM products RIGHT JOIN categories
ON products.category_id = categories.category_id;

-- 8. Төлемі бар/жоқ тапсырыстар (LEFT JOIN)
SELECT orders.order_id, payments.payment_id, payments.payment_status
FROM orders LEFT JOIN payments
ON orders.order_id = payments.order_id;

-- 9. FULL OUTER JOIN баламасы (MySQL: LEFT JOIN + RIGHT JOIN UNION)
SELECT customers.customer_id, customers.first_name, orders.order_id
FROM customers LEFT JOIN orders
ON customers.customer_id = orders.customer_id
UNION
SELECT customers.customer_id, customers.first_name, orders.order_id
FROM customers RIGHT JOIN orders
ON customers.customer_id = orders.customer_id;
