
-- KAMPUS KAFE YONETIM SISTEMI
-- ODEV 3 - SQL SORGULARI

-- 1. Tum urunleri listeleme
SELECT *
FROM Urunler;

-- 2. Fiyati 100 TL'den fazla olan urunler
SELECT *
FROM Urunler
WHERE fiyat > 100;

-- 3. Siparisleri musteri bilgileriyle listeleme
SELECT
    Siparisler.siparis_id,
    Musteriler.ad,
    Musteriler.soyad,
    Siparisler.siparis_tarihi
FROM Siparisler
INNER JOIN Musteriler
ON Siparisler.musteri_id = Musteriler.musteri_id;

-- 4. Her kategorideki urun sayisi
SELECT
    kategori,
    COUNT(*) AS urun_sayisi
FROM Urunler
GROUP BY kategori;

-- 5. En cok siparis veren musteriler
SELECT
    Musteriler.ad,
    Musteriler.soyad,
    COUNT(Siparisler.siparis_id) AS siparis_sayisi
FROM Musteriler
LEFT JOIN Siparisler
ON Musteriler.musteri_id = Siparisler.musteri_id
GROUP BY Musteriler.musteri_id, Musteriler.ad, Musteriler.soyad;

-- 6. Siparislerin toplam tutarlari
SELECT
    Siparisler.siparis_id,
    SUM(SiparisDetay.adet * SiparisDetay.birim_fiyat) AS toplam_tutar
FROM Siparisler
INNER JOIN SiparisDetay
ON Siparisler.siparis_id = SiparisDetay.siparis_id
GROUP BY Siparisler.siparis_id;
