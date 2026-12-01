
-- Etkinlik ve Bilet Rezervasyon Sistemi
-- Veritabanı Tablolarının Oluşturulması

CREATE TABLE customer (
    customer_id INTEGER PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(150) NOT NULL
);

CREATE TABLE category (
    category_id INTEGER PRIMARY KEY,
    name VARCHAR(80) NOT NULL
);

CREATE TABLE event (
    event_id INTEGER PRIMARY KEY,
    category_id INTEGER NOT NULL,
    title VARCHAR(150) NOT NULL,
    event_date DATE NOT NULL,
    ticket_price DECIMAL(10,2) NOT NULL
);

CREATE TABLE reservation (
    reservation_id INTEGER PRIMARY KEY,
    customer_id INTEGER NOT NULL,
    event_id INTEGER NOT NULL,
    reservation_date DATE NOT NULL,
    ticket_count INTEGER NOT NULL
);
