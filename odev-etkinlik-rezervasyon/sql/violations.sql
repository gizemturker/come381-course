
-- Veri Bütünlüğü Kısıtlarının Test Edilmesi

-- 1. NOT NULL ihlali
-- Müşteri adı boş bırakılamaz.
INSERT INTO customer
(customer_id, full_name, email)
VALUES
(5, NULL, 'test@example.com');


-- 2. UNIQUE ihlali
-- Aynı e-posta adresi tekrar kullanılamaz.
INSERT INTO customer
(customer_id, full_name, email)
VALUES
(6, 'Test Kullanıcı', 'ayse@example.com');


-- 3. CHECK ihlali
-- Bilet fiyatı negatif olamaz.
INSERT INTO event
(event_id, category_id, title, event_date, ticket_price)
VALUES
(6, 1, 'Hatalı Etkinlik', '2027-07-10', -100);


-- 4. FOREIGN KEY ihlali
-- Var olmayan kategoriye etkinlik eklenemez.
INSERT INTO event
(event_id, category_id, title, event_date, ticket_price)
VALUES
(7, 99, 'Bilinmeyen Kategori', '2027-07-15', 300);


-- 5. RESTRICT testi
-- Etkinliği bulunan kategori silinemez.
DELETE FROM category
WHERE category_id = 1;


-- 6. CASCADE testi
-- Etkinlik silindiğinde rezervasyonları da silinir.
DELETE FROM event
WHERE event_id = 1;
