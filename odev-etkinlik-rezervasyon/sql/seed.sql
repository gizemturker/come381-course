
-- Örnek Verilerin Eklenmesi

-- Müşteriler
INSERT INTO customer
(customer_id, full_name, email)
VALUES
(1, 'Ayşe Yılmaz', 'ayse@example.com'),
(2, 'Mehmet Demir', 'mehmet@example.com'),
(3, 'Zeynep Kaya', 'zeynep@example.com'),
(4, 'Ali Çelik', 'ali@example.com');

-- Etkinlik kategorileri
INSERT INTO category
(category_id, name)
VALUES
(1, 'Konser'),
(2, 'Tiyatro'),
(3, 'Konferans');

-- Etkinlikler
INSERT INTO event
(event_id, category_id, title, event_date, ticket_price)
VALUES
(1, 1, 'Yaz Müzik Festivali', '2027-06-10', 750),
(2, 1, 'Akustik Gece', '2027-06-15', 400),
(3, 2, 'Küçük Prens Tiyatrosu', '2027-06-20', 550),
(4, 3, 'Yapay Zeka Zirvesi', '2027-06-25', 900),
(5, 2, 'Komedi Gecesi', '2027-07-01', 350);

-- Rezervasyonlar
INSERT INTO reservation
(reservation_id, customer_id, event_id,
reservation_date, ticket_count)
VALUES
(1, 1, 1, '2026-12-01', 2),
(2, 1, 2, '2026-12-01', 1),
(3, 2, 1, '2026-12-02', 3),
(4, 2, 3, '2026-12-02', 2),
(5, 3, 4, '2026-12-03', 1);
