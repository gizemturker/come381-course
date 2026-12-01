
-- İlişkisel Cebir Sorgularının SQL Karşılıkları

-- D1: Bilet fiyatı 500 TL'den yüksek etkinlikler
SELECT title
FROM event
WHERE ticket_price > 500;


-- D2: Müşterilerin rezervasyon yaptıkları etkinlikler
SELECT DISTINCT c.full_name, e.title
FROM customer c
JOIN reservation r
ON c.customer_id = r.customer_id
JOIN event e
ON e.event_id = r.event_id;


-- D3: Konser veya tiyatro etkinliğine
-- rezervasyon yapan müşteriler
SELECT DISTINCT r.customer_id
FROM reservation r
JOIN event e ON r.event_id = e.event_id
JOIN category c ON e.category_id = c.category_id
WHERE c.name = 'Konser'

UNION

SELECT DISTINCT r.customer_id
FROM reservation r
JOIN event e ON r.event_id = e.event_id
JOIN category c ON e.category_id = c.category_id
WHERE c.name = 'Tiyatro';


-- D4: Hiç rezervasyon yapmamış müşteriler
SELECT customer_id
FROM customer

EXCEPT

SELECT customer_id
FROM reservation;


-- D5: Aynı kategorideki farklı etkinlik çiftleri
SELECT a.title, b.title
FROM event a
JOIN event b
ON a.category_id = b.category_id
AND a.event_id < b.event_id;


-- D6: Bütün konser etkinliklerine rezervasyon yapan müşteriler
SELECT DISTINCT c.customer_id
FROM customer c
WHERE NOT EXISTS (
    SELECT 1
    FROM event e
    JOIN category cat
    ON e.category_id = cat.category_id
    WHERE cat.name = 'Konser'
    AND NOT EXISTS (
        SELECT 1
        FROM reservation r
        WHERE r.customer_id = c.customer_id
        AND r.event_id = e.event_id
    )
);
