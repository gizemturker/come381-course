
# Veritabanı Normalizasyonu

## 1. Normalizasyon Nedir?

Normalizasyon, veritabanındaki veri tekrarlarını azaltmak ve veri bütünlüğünü sağlamak amacıyla tabloların düzenlenmesi işlemidir.

Bu projede tablolar normalizasyon ilkelerine uygun olarak tasarlanmıştır.

## 2. Birinci Normal Form (1NF)

Birinci normal formda her hücre tek bir değer içermelidir.

Projede müşteri bilgileri, etkinlik bilgileri ve rezervasyon bilgileri ayrı alanlarda tutulmuştur. Her tabloda birincil anahtar bulunmaktadır.

## 3. İkinci Normal Form (2NF)

İkinci normal form için tablonun birinci normal formda olması ve anahtar olmayan alanların birincil anahtarın tamamına bağlı olması gerekir.

Projede her tabloda tek alanlı birincil anahtar kullanılmıştır. Diğer alanlar ilgili tablonun anahtarına bağlıdır.

## 4. Üçüncü Normal Form (3NF)

Üçüncü normal formda anahtar olmayan alanlar arasında geçişli bağımlılık bulunmamalıdır.

Müşteri, kategori, etkinlik ve rezervasyon bilgileri ayrı tablolarda tutulmuştur. Böylece aynı bilgilerin gereksiz şekilde tekrarlanması önlenmiştir.

## 5. Sonuç

Veritabanı tasarımında normalizasyon ilkeleri dikkate alınarak veri tekrarının azaltılması, güncelleme hatalarının önlenmesi ve veri bütünlüğünün korunması amaçlanmıştır.
