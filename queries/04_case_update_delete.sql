USE techmarket_db;

-- CASE 1: баға сегменті
SELECT product_name, price,
CASE
  WHEN price >= 500000 THEN 'Premium'
  WHEN price >= 150000 THEN 'Standard'
  ELSE 'Budget'
END AS price_segment
FROM products;

-- CASE 2: қоймадағы қалдық
SELECT product_name, stock_quantity,
CASE
  WHEN stock_quantity = 0 THEN 'Жоқ'
  WHEN stock_quantity < 10 THEN 'Аз қалды'
  ELSE 'Жеткілікті'
END AS stock_status
FROM products;

-- CASE 3: тапсырыс статусы
SELECT order_id, status,
CASE status
  WHEN 'Delivered' THEN 'Жеткізілді'
  WHEN 'Shipped' THEN 'Жолда'
  WHEN 'Processing' THEN 'Өңделуде'
  WHEN 'Cancelled' THEN 'Бас тартылды'
  ELSE 'Жаңа'
END AS status_kz
FROM orders;

-- CASE 4: клиентке бонус деңгейі
SELECT customer_id, SUM(total_amount) AS spending,
CASE
  WHEN SUM(total_amount) >= 600000 THEN 'Gold'
  WHEN SUM(total_amount) >= 250000 THEN 'Silver'
  ELSE 'Bronze'
END AS customer_level
FROM orders GROUP BY customer_id;

-- UPDATE 1: белгілі категория тауарларының бағасын 5% көтеру
UPDATE products SET price = ROUND(price * 1.05, 2)
WHERE category_id = 1;

-- UPDATE 2: төмен қалдықтағы тауарларды белгілеу үшін санын түзету мысалы
UPDATE products SET stock_quantity = stock_quantity + 5
WHERE product_id = 10;

-- DELETE: тесттік сәтсіз төлемді жою (демо дерек)
DELETE FROM payments WHERE payment_status = 'Failed' AND payment_id = 8;

-- ALTER 1: клиентке қосымша баған қосу
ALTER TABLE customers ADD COLUMN loyalty_points INT NOT NULL DEFAULT 0;

-- ALTER 2: өнімге кепілдік мерзімін қосу
ALTER TABLE products ADD COLUMN warranty_months INT NOT NULL DEFAULT 12;

-- DROP: демонстрациялық уақытша кестені жою
CREATE TABLE IF NOT EXISTS temp_import_log (
  log_id INT PRIMARY KEY,
  note VARCHAR(100)
);
DROP TABLE IF EXISTS temp_import_log;
