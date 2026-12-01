
# ER Diyagramı – Etkinlik ve Bilet Rezervasyon Sistemi

## 1. Varlıklar

### CUSTOMER (Müşteri)
- customer_id (Primary Key)
- full_name
- email

### CATEGORY (Kategori)
- category_id (Primary Key)
- name

### EVENT (Etkinlik)
- event_id (Primary Key)
- category_id (Foreign Key)
- title
- event_date
- ticket_price

### RESERVATION (Rezervasyon)
- reservation_id (Primary Key)
- customer_id (Foreign Key)
- event_id (Foreign Key)
- reservation_date
- ticket_count

## 2. Varlıklar Arasındaki İlişkiler

- Bir kategori birden fazla etkinliğe sahip olabilir.
- Her etkinlik yalnızca bir kategoriye bağlıdır.
- Bir müşteri birden fazla rezervasyon yapabilir.
- Bir etkinlik birden fazla rezervasyona sahip olabilir.
- Rezervasyon tablosu müşteri ve etkinlik arasındaki çoktan çoğa ilişkiyi çözer.

## 3. ER Diyagramı

```mermaid
erDiagram
    CATEGORY ||--o{ EVENT : contains
    CUSTOMER ||--o{ RESERVATION : makes
    EVENT ||--o{ RESERVATION : receives

    CUSTOMER {
        int customer_id PK
        string full_name
        string email
    }

    CATEGORY {
        int category_id PK
        string name
    }

    EVENT {
        int event_id PK
        int category_id FK
        string title
        date event_date
        decimal ticket_price
    }

    RESERVATION {
        int reservation_id PK
        int customer_id FK
        int event_id FK
        date reservation_date
        int ticket_count
    }
```

## 4. Sonuç

Veritabanı dört temel tablodan oluşmaktadır.
Tablolar arasındaki ilişkiler Primary Key ve
Foreign Key kullanılarak sağlanmıştır.
