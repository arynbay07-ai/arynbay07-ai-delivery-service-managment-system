USE techmarket_db;

-- 1. Барлық тауарлар
SELECT * FROM products;

-- 2. Қайталанбайтын қалалар
SELECT DISTINCT city FROM customers;

-- 3. Бағасы 100 000 мен 500 000 аралығындағы тауарлар
SELECT product_name, price FROM products
WHERE price BETWEEN 100000 AND 500000;

-- 4. Алматы немесе Астана қаласындағы клиенттер
SELECT first_name, last_name, city FROM customers
WHERE city IN ('Алматы','Астана');

-- 5. Атауы TechBook сөзінен басталатын тауарлар
SELECT product_name FROM products
WHERE product_name LIKE 'TechBook%';

-- 6. Қоймадағы саны 10-нан аз тауарлар
SELECT product_name, stock_quantity FROM products
WHERE stock_quantity < 10;

-- 7. Жеткізілген және сомасы 100 000-нан жоғары тапсырыстар
SELECT order_id, total_amount FROM orders
WHERE status = 'Delivered' AND total_amount > 100000;

-- 8. Бағасы 50 000-нан төмен немесе рейтингі 4.5-тен жоғары тауарлар
SELECT product_name, price, rating FROM products
WHERE price < 50000 OR rating > 4.5
ORDER BY rating DESC
LIMIT 10;

-- 9. Бас тартылмаған тапсырыстар
SELECT order_id, status FROM orders
WHERE NOT status = 'Cancelled';

-- 10. Ең қымбат тауарлар
SELECT product_name, price FROM products
ORDER BY price DESC LIMIT 5;
