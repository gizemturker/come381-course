
-- Veri Bütünlüğü Kısıtları

-- Müşteri e-posta adresleri benzersiz olmalıdır.
ALTER TABLE customer
ADD CONSTRAINT uq_customer_email
UNIQUE(email);

-- Kategori isimleri benzersiz olmalıdır.
ALTER TABLE category
ADD CONSTRAINT uq_category_name
UNIQUE(name);

-- Bilet fiyatı sıfırdan büyük olmalıdır.
ALTER TABLE event
ADD CONSTRAINT ck_ticket_price
CHECK(ticket_price > 0);

-- Etkinlik kategoriye bağlı olmalıdır.
ALTER TABLE event
ADD CONSTRAINT fk_event_category
FOREIGN KEY(category_id)
REFERENCES category(category_id)
ON DELETE RESTRICT;

-- Rezervasyon müşteriye bağlı olmalıdır.
ALTER TABLE reservation
ADD CONSTRAINT fk_reservation_customer
FOREIGN KEY(customer_id)
REFERENCES customer(customer_id)
ON DELETE RESTRICT;

-- Rezervasyon etkinliğe bağlı olmalıdır.
ALTER TABLE reservation
ADD CONSTRAINT fk_reservation_event
FOREIGN KEY(event_id)
REFERENCES event(event_id)
ON DELETE CASCADE;

-- Bilet sayısı sıfırdan büyük olmalıdır.
ALTER TABLE reservation
ADD CONSTRAINT ck_ticket_count
CHECK(ticket_count > 0);

-- Aynı müşteri aynı etkinliğe ikinci kez
-- rezervasyon yapamamalıdır.
ALTER TABLE reservation
ADD CONSTRAINT uq_reservation
UNIQUE(customer_id, event_id);
