BEGIN;

--ilk olarak: Sıcak İçecek fiyatları
SELECT name, price FROM product WHERE category = 'Sıcak İçecek' ORDER BY product_id;

-- Komut 1: Fiyatları 5 TL artırır
UPDATE product
SET price = price + 5
WHERE category = 'Sıcak İçecek';

-- Sonra: Güncellenmiş fiyatlar
SELECT name, price FROM product WHERE category = 'Sıcak İçecek' ORDER BY product_id;

-- Komut 2: Hata verecek hatalı kayıt ekleme denemesi
INSERT INTO order_item (order_id, product_id, quantity)
VALUES (1, 999, 1);
ROLLBACK;

-- geri alma: Fiyatların eski haline döndüğünü doğrulama
SELECT name, price FROM product WHERE category = 'Sıcak İçecek' ORDER BY product_id;