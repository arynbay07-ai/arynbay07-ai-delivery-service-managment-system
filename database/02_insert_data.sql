USE techmarket_db;

INSERT INTO categories (category_name, description) VALUES
('Ноутбуктер','Жеке және жұмыс ноутбуктері'),
('Смартфондар','Ұялы телефондар'),
('Мониторлар','Компьютер мониторлары'),
('Құлаққаптар','Сымды және сымсыз аудио'),
('Периферия','Пернетақта және тышқан');

INSERT INTO suppliers (supplier_name,country,phone,email) VALUES
('TechWorld','Қазақстан','+77010000001','sales@techworld.kz'),
('Global Electronics','Қытай','+86001000002','info@global-elec.example'),
('Digital Market','Оңтүстік Корея','+82001000003','sales@digitalmarket.example'),
('Smart Supply','Қазақстан','+77010000004','contact@smartsupply.kz');

INSERT INTO customers (first_name,last_name,email,phone,city,registration_date) VALUES
('Айдана','Серік','aidana@example.com','+77011110001','Алматы','2025-01-10'),
('Диас','Ермек','dias@example.com','+77011110002','Астана','2025-01-15'),
('Аружан','Нұрлан','aruzhan@example.com','+77011110003','Шымкент','2025-02-01'),
('Мирас','Әли','miras@example.com','+77011110004','Алматы','2025-02-12'),
('Дана','Қайрат','dana@example.com','+77011110005','Қарағанды','2025-03-03'),
('Әлихан','Бек','alikhan@example.com','+77011110006','Астана','2025-03-18'),
('Мәдина','Орал','madina@example.com','+77011110007','Ақтөбе','2025-04-02'),
('Нұрсұлтан','Талғат','nursultan@example.com','+77011110008','Алматы','2025-04-20'),
('Інжу','Асқар','inzhu@example.com','+77011110009','Тараз','2025-05-11'),
('Ерасыл','Марат','yerasyl@example.com','+77011110010','Павлодар','2025-05-21'),
('Амина','Бауыржан','amina@example.com','+77011110011','Астана','2025-06-04'),
('Рамазан','Саян','ramazan@example.com','+77011110012','Алматы','2025-06-19');

INSERT INTO products (product_name,category_id,supplier_id,price,stock_quantity,rating) VALUES
('TechBook Pro 14',1,1,620000,12,4.8),
('TechBook Air 13',1,2,480000,8,4.6),
('Galaxy Nova S',2,3,390000,20,4.7),
('PixelOne X',2,2,330000,15,4.5),
('ViewMax 27',3,1,145000,10,4.4),
('ViewMax 24',3,4,99000,25,4.2),
('SoundBeat Wireless',4,3,45000,40,4.6),
('SoundBeat Pro',4,2,78000,18,4.9),
('KeyBoard K2',5,4,25000,50,4.1),
('Mouse M5',5,1,12000,65,4.0),
('TechBook Gamer',1,3,850000,4,4.9),
('Galaxy Nova Lite',2,4,210000,22,4.3),
('Studio Monitor 32',3,2,260000,6,4.7),
('BassPods Mini',4,1,29000,32,3.9),
('Mechanical Keys',5,3,56000,14,4.8);

INSERT INTO orders (customer_id,order_date,status,total_amount) VALUES
(1,'2025-07-01','Delivered',665000),
(2,'2025-07-03','Delivered',390000),
(3,'2025-07-05','Shipped',45000),
(4,'2025-07-08','Delivered',244000),
(5,'2025-07-10','Processing',480000),
(6,'2025-07-12','Delivered',330000),
(1,'2025-08-02','Delivered',123000),
(8,'2025-08-04','Cancelled',99000),
(9,'2025-08-08','Delivered',875000),
(10,'2025-08-12','Shipped',145000),
(2,'2025-08-15','Delivered',78000),
(11,'2025-08-18','Processing',620000),
(12,'2025-09-01','Delivered',57000),
(3,'2025-09-04','Delivered',210000),
(4,'2025-09-07','New',260000),
(5,'2025-09-10','Delivered',112000);

INSERT INTO order_items (order_id,product_id,quantity,unit_price) VALUES
(1,1,1,620000),(1,9,1,25000),(1,10,1,12000),(1,14,1,29000),
(2,3,1,390000),(3,7,1,45000),(4,5,1,145000),(4,9,2,25000),(4,10,4,12000),
(5,2,1,480000),(6,4,1,330000),(7,8,1,78000),(7,10,2,12000),
(8,6,1,99000),(9,11,1,850000),(9,10,2,12000),(10,5,1,145000),
(11,8,1,78000),(12,1,1,620000),(13,9,1,25000),(13,7,1,32000),
(14,12,1,210000),(15,13,1,260000),(16,15,2,56000);

INSERT INTO payments (order_id,payment_date,payment_method,payment_status,amount,transaction_code) VALUES
(1,'2025-07-01','Card','Paid',665000,'TM-PAY-001'),
(2,'2025-07-03','BankTransfer','Paid',390000,'TM-PAY-002'),
(3,'2025-07-05','Card','Pending',45000,'TM-PAY-003'),
(4,'2025-07-08','Cash','Paid',244000,'TM-PAY-004'),
(5,'2025-07-10','Card','Pending',480000,'TM-PAY-005'),
(6,'2025-07-12','Card','Paid',330000,'TM-PAY-006'),
(7,'2025-08-02','Card','Paid',123000,'TM-PAY-007'),
(8,'2025-08-04','Card','Failed',99000,'TM-PAY-008'),
(9,'2025-08-08','BankTransfer','Paid',875000,'TM-PAY-009'),
(10,'2025-08-12','Cash','Pending',145000,'TM-PAY-010'),
(11,'2025-08-15','Card','Paid',78000,'TM-PAY-011'),
(12,'2025-08-18','Card','Pending',620000,'TM-PAY-012'),
(13,'2025-09-01','Cash','Paid',57000,'TM-PAY-013'),
(14,'2025-09-04','Card','Paid',210000,'TM-PAY-014'),
(15,'2025-09-07','BankTransfer','Pending',260000,'TM-PAY-015'),
(16,'2025-09-10','Card','Paid',112000,'TM-PAY-016');
