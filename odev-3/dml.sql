
-- KAMPUS KAFE - DML ISLEMLERI
-- ODEV 3

\set VERBOSITY verbose

BEGIN;

-- Islem oncesi sicak icecek fiyatlari
SELECT name, price
FROM product
WHERE category = 'Sıcak İçecek'
ORDER BY product_id;

-- Komut 1: Sicak iceceklerin fiyatini 5 TL artir
UPDATE product
SET price = price + 5
WHERE category = 'Sıcak İçecek';

-- Guncelleme sonrasi fiyatlari kontrol et
SELECT name, price
FROM product
WHERE category = 'Sıcak İçecek'
ORDER BY product_id;

-- Komut 2: Var olmayan 999 numarali urunu siparise ekle
INSERT INTO order_item (order_id, product_id, quantity)
VALUES (1, 999, 1);

-- Yapilan islemleri geri al
ROLLBACK;

-- ROLLBACK sonrasi fiyatlari kontrol et
SELECT name, price
FROM product
WHERE category = 'Sıcak İçecek'
ORDER BY product_id;
