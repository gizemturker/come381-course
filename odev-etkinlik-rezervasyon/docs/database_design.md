
# Veritabanı Tasarımı

## 1. Genel Bakış

Etkinlik ve Bilet Rezervasyon Sistemi, kullanıcıların etkinlikleri inceleyebilmesini ve bu etkinliklere rezervasyon yapabilmesini sağlayan ilişkisel bir veritabanı projesidir.

Veritabanı PostgreSQL kullanılarak tasarlanmıştır.

## 2. Tablolar

### CUSTOMER

Müşteri bilgilerini saklar.

- customer_id: Birincil anahtar
- full_name: Müşterinin adı ve soyadı
- email: E-posta adresi

### CATEGORY

Etkinlik kategorilerini saklar.

- category_id: Birincil anahtar
- category_name: Kategori adı

### EVENT

Etkinlik bilgilerini saklar.

- event_id: Birincil anahtar
- category_id: Kategori tablosuna dış anahtar
- title: Etkinlik adı
- event_date: Etkinlik tarihi
- ticket_price: Bilet fiyatı

### RESERVATION

Müşterilerin rezervasyon bilgilerini saklar.

- reservation_id: Birincil anahtar
- customer_id: Müşteri tablosuna dış anahtar
- event_id: Etkinlik tablosuna dış anahtar
- reservation_date: Rezervasyon tarihi
- ticket_count: Bilet sayısı

## 3. Tablolar Arasındaki İlişkiler

- Bir kategori birden fazla etkinliğe sahip olabilir.
- Her etkinlik bir kategoriye bağlıdır.
- Bir müşteri birden fazla rezervasyon yapabilir.
- Her rezervasyon bir müşteriye aittir.
- Bir etkinlik için birden fazla rezervasyon yapılabilir.
- Her rezervasyon belirli bir etkinliğe aittir.

## 4. Anahtarlar ve Kısıtlamalar

Veritabanında veri bütünlüğünü sağlamak amacıyla aşağıdaki kısıtlamalar kullanılmıştır:

- PRIMARY KEY: Her kaydı benzersiz tanımlar.
- FOREIGN KEY: Tablolar arasındaki ilişkileri sağlar.
- UNIQUE: E-posta ve kategori adlarının tekrarını önler.
- CHECK: Bilet fiyatı ve bilet sayısının pozitif olmasını sağlar.
- NOT NULL: Zorunlu alanların boş bırakılmasını engeller.

## 5. Sonuç

Veritabanı tasarımı, tekrar eden verileri azaltmayı ve tablolar arasındaki ilişkileri düzenli şekilde yönetmeyi amaçlamaktadır.
