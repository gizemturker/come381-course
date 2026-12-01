
# Kampus Kafe - NULL Deneyleri

## Deney 1

**Sorgu:**
```sql
SELECT COUNT(*), COUNT(phone) FROM customer;
```

**Tahminim:** COUNT(*) tüm müşteri kayıtlarını sayar. COUNT(phone) ise yalnızca telefon bilgisi bulunan müşterileri sayar.

**Sonuç:** COUNT(*) tüm satırları, COUNT(phone) telefon sütununda NULL olmayan değerleri saymıştır.

**Yorum:** İki sonuç arasındaki fark, bazı müşterilerin telefon bilgilerinin boş olmasından kaynaklanmaktadır.

## Deney 2

**Sorgu:**
```sql
SELECT AVG(age), SUM(age) / COUNT(*) FROM customer;
```

**Tahminim:** AVG(age) yaş bilgisi bulunan müşterilerin ortalamasını hesaplar. SUM(age) / COUNT(*) ise tüm müşterileri saydığı için farklı bir sonuç verebilir.

**Sonuç:** AVG(age) NULL değerleri hesaba katmaz. SUM(age) / COUNT(*) ise tüm müşteri sayısına böler.

**Yorum:** NULL değerler AVG fonksiyonu tarafından dikkate alınmaz. Bu nedenle iki hesaplama farklı sonuç verebilir.
