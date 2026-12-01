USE techmarket_db;

-- Қосымша индекстер
CREATE INDEX idx_products_name ON products(product_name);
CREATE INDEX idx_products_price ON products(price);
CREATE INDEX idx_orders_date_status ON orders(order_date, status);
CREATE INDEX idx_orders_customer ON orders(customer_id);
CREATE INDEX idx_payments_status ON payments(payment_status);

-- Қайталанатын бір тауарды бір тапсырысқа екі рет қоспауға арналған бірегейлік
ALTER TABLE order_items
ADD CONSTRAINT uq_order_product UNIQUE (order_id, product_id);
