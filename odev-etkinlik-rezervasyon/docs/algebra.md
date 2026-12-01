
# İlişkisel Cebir Sorguları

Bu bölümde Etkinlik ve Bilet Rezervasyon Sistemi
için altı farklı ilişkisel cebir sorgusu hazırlanmıştır.

## D1 - Bilet Fiyatı 500 TL'den Yüksek Etkinlikler

İlişkisel Cebir:

π_title (σ_ticket_price > 500 (EVENT))

Açıklama:
Bilet fiyatı 500 TL'den yüksek olan etkinliklerin
isimleri listelenir.

## D2 - Müşterilerin Rezervasyon Yaptıkları Etkinlikler

İlişkisel Cebir:

π_full_name,title (CUSTOMER ⋈ RESERVATION ⋈ EVENT)

Açıklama:
Müşterilerin isimleri ve rezervasyon yaptıkları
etkinliklerin isimleri listelenir.

## D3 - Konser veya Tiyatro Etkinliğine Rezervasyon Yapan Müşteriler

İlişkisel Cebir:

R_konser ∪ R_tiyatro

Açıklama:
Konser veya tiyatro etkinliklerine rezervasyon
yapan müşterilerin kimlikleri bulunur.
Birleşim işlemi kullanılır.

## D4 - Hiç Rezervasyon Yapmamış Müşteriler

İlişkisel Cebir:

π_customer_id(CUSTOMER)
-
π_customer_id(RESERVATION)

Açıklama:
Müşteri tablosundaki kayıtlar ile rezervasyon
tablosundaki müşteri kimlikleri karşılaştırılır.
Rezervasyon yapmamış müşteriler bulunur.

## D5 - Aynı Kategorideki Farklı Etkinlik Çiftleri

İlişkisel Cebir:

σ_A.category_id=B.category_id AND A.event_id<B.event_id
(ρ_A(EVENT) × ρ_B(EVENT))

Açıklama:
Aynı kategoriye ait farklı etkinlikler listelenir.
Kartezyen çarpım ve seçim işlemleri kullanılır.

## D6 - Bütün Konser Etkinliklerine Rezervasyon Yapan Müşteriler

İlişkisel Cebir:

π_customer_id,event_id(RESERVATION)
÷
π_event_id(σ_name='Konser'(EVENT ⋈ CATEGORY))

Açıklama:
Bölme işlemi kullanılarak bütün konser
etkinliklerine rezervasyon yapan müşteriler bulunur.

## Sonuç

Bu sorgular sayesinde seçim, izdüşüm, birleşim,
fark, birleştirme, kartezyen çarpım ve bölme
işlemleri uygulanmıştır.
