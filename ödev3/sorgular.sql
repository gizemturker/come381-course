--BÖLÜM1 SORGULAR
-- Q1 için 50 TL'den yüksek ürünleri pahalıdan ucuza sıralamak için:
--SELECT *FROM product WHERE price > 50 ORDER BY price DESC;

-- Q2 YBS bölümündeki müşterilerin adlarını alfabetik sıralar 
--SELECT full_name FROM customer WHERE department = 'YBS' ORDER BY full_name;

--Q3 her siparişin numarasını tarihini ve müşteri adını listeler
--SELECT orders.order_id, orders.order_date, customer.full_name FROM orders INNER JOIN customer ON customer.customer_id = customer.customer_id;

--Q4 Her siparişin ürün adını ve sipariş adedini listeler
--SELECT PRODUCT.name, order_item.quantity 
--FROM order_item
--INNER JOIN product ON order_item.product_id = product.product_id;

--Q5 her müşterinin sipariş adedini ve müşteri adını listeler
--SELECT customer.full_name, COUNT(orders.order_id) AS total_orders
--FROM customer
--LEFT JOIN orders ON customer.customer_id = orders.customer_id 
--GROUP BY customer.full_name;

--Q6 Her kategorideki ürünün ortalama fiyatlarını listeler
--SELECT category, AVG(price)  AS average_price 
--FROM product
--GROUP BY category;