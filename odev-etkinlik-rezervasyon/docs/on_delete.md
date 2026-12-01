
# ON DELETE Politikaları

Bu projede veri bütünlüğünü korumak amacıyla
RESTRICT ve CASCADE silme politikaları kullanılmıştır.

## 1. RESTRICT

Kategori tablosu ile etkinlik tablosu arasında
RESTRICT ilişkisi bulunmaktadır.

Bir kategoriye bağlı etkinlikler varsa
ilgili kategori silinemez.

Müşteri tablosu ile rezervasyon tablosunda da
RESTRICT politikası uygulanmıştır.

Rezervasyonu bulunan müşteri silinemez.

## 2. CASCADE

Etkinlik tablosu ile rezervasyon tablosu arasında
CASCADE politikası kullanılmıştır.

Bir etkinlik silindiğinde o etkinliğe ait
rezervasyon kayıtları da otomatik olarak silinir.

## 3. Sonuç

RESTRICT yanlışlıkla veri kaybını önler.
CASCADE ise ilişkili kayıtların birlikte
silinmesini sağlar.
