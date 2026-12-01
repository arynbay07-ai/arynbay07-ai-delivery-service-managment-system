# Database Documentation

## Кестелер
| Кесте | Мақсаты | Негізгі кілт | Байланыс |
|---|---|---|---|
| customers | Клиенттер | customer_id | orders-пен 1:M |
| categories | Тауар санаттары | category_id | products-пен 1:M |
| suppliers | Жеткізушілер | supplier_id | products-пен 1:M |
| products | Тауар каталогы | product_id | categories және suppliers кестелеріне FK |
| orders | Клиент тапсырыстары | order_id | customers-пен M:1; order_items және payments-пен 1:M |
| order_items | Тапсырыс позициялары | order_item_id | orders және products кестелеріне FK |
| payments | Төлемдер | payment_id | orders-пен M:1 |

## Маңызды бағандар
- `customers.email` — бірегей электрондық пошта.
- `products.price` — тауардың ағымдағы бағасы, DECIMAL(10,2).
- `orders.total_amount` — тапсырыстың жалпы сомасы.
- `order_items.quantity` және `unit_price` — сатылған саны мен сату кезіндегі бірлік бағасы.
- `payments.payment_status` — Pending, Paid немесе Failed.

## Байланыстар
- Бір клиентте бірнеше тапсырыс болуы мүмкін.
- Бір категорияда бірнеше тауар болады.
- Бір жеткізуші бірнеше тауар жеткізе алады.
- Бір тапсырыста бірнеше тауар позициясы болады.
- Бір тапсырысқа бір немесе бірнеше төлем әрекеті тіркелуі мүмкін.

## Нормализация
Клиент, категория және жеткізуші туралы деректер жеке кестелерде сақталады. Тапсырыс пен тауар арасындағы көп-көпке байланыс `order_items` аралық кестесі арқылы шешілген.
