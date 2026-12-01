
# Kurulum ve Çalıştırma Rehberi

## 1. Gereksinimler

Projeyi çalıştırmak için aşağıdaki araçlar gereklidir:

- PostgreSQL
- pgAdmin veya PostgreSQL komut satırı aracı

## 2. Veritabanının Oluşturulması

PostgreSQL üzerinde aşağıdaki komutla yeni bir veritabanı oluşturulur:

```sql
CREATE DATABASE etkinlik_rezervasyon;
```

Oluşturulan veritabanına bağlanılır.

## 3. SQL Dosyalarının Çalıştırılması

Dosyalar aşağıdaki sırayla çalıştırılmalıdır:

1. `sql/schema.sql`
2. `sql/constraints.sql`
3. `sql/seed.sql`
4. `sql/algebra.sql`

Bu sıralama, tabloların ve ilişkilerin doğru şekilde oluşturulmasını sağlar.

## 4. Sorguların Kontrol Edilmesi

`algebra.sql` dosyasındaki sorgular çalıştırılarak etkinlikler, müşteriler ve rezervasyonlar üzerinde işlemler yapılabilir.

## 5. Hata Testleri

`sql/violations.sql` dosyası kısıtlamaları test etmek amacıyla hazırlanmıştır.

Bu dosyadaki bazı komutların hata vermesi beklenmektedir. CASCADE testi etkinlik ve ilişkili rezervasyon kayıtlarını silebilir. Bu nedenle test dosyası diğer sorgulardan sonra çalıştırılmalıdır.

## 6. Sonuç

Bu proje PostgreSQL kullanılarak hazırlanmış bir etkinlik ve bilet rezervasyon veritabanı örneğidir.
