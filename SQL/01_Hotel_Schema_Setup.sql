-- 01_Hotel_Schema_Setup.sql
-- Schema and sample data for Hotel Management System

DROP TABLE IF EXISTS booking_commercials;
DROP TABLE IF EXISTS bookings;
DROP TABLE IF EXISTS items;
DROP TABLE IF EXISTS users;

CREATE TABLE users (
    user_id VARCHAR PRIMARY KEY,
    name VARCHAR,
    phone_number VARCHAR,
    mail_id VARCHAR,
    billing_address VARCHAR
);

CREATE TABLE bookings (
    booking_id VARCHAR PRIMARY KEY,
    booking_date TIMESTAMP,
    room_no VARCHAR,
    user_id VARCHAR REFERENCES users(user_id)
);

CREATE TABLE items (
    item_id VARCHAR PRIMARY KEY,
    item_name VARCHAR,
    item_rate NUMERIC
);

CREATE TABLE booking_commercials (
    id VARCHAR PRIMARY KEY,
    booking_id VARCHAR REFERENCES bookings(booking_id),
    bill_id VARCHAR,
    bill_date TIMESTAMP,
    item_id VARCHAR REFERENCES items(item_id),
    item_quantity NUMERIC
);

-- Sample users
INSERT INTO users VALUES
('21wrcxuy-67erfn','John Doe','97XXXXXXXX','john.doe@example.com, XX Street'),
('u-0002','Alice Smith','98XXXXXXXX','alice.smith@example.com, YY Street'),
('u-0003','Bob Lee','99XXXXXXXX','bob.lee@example.com, ZZ Street');

-- Sample bookings
INSERT INTO bookings VALUES
('bk-09f3e-95hj','2021-09-23 07:36:48','rm-101','21wrcxuy-67erfn'),
('bk-nov-001','2021-11-05 10:12:00','rm-202','u-0002'),
('bk-nov-002','2021-11-20 18:30:00','rm-303','u-0003'),
('bk-oct-01','2021-10-15 09:00:00','rm-404','u-0002'),
('bk-09f3e-95hk','2021-11-05 11:00:00','rm-101','21wrcxuy-67erfn');

-- Sample items
INSERT INTO items VALUES
('itm-a9e8-q8fu','Tawa Paratha',18),
('itm-a07vh-aer8','Mix Veg',89),
('itm-w978-23u4','Paneer Butter Masala',199),
('itm-cx12-998','Masala Dosa',75);

-- Sample booking_commercials
INSERT INTO booking_commercials VALUES
('q34r-3q4o8-q34u','bk-09f3e-95hj','bl-0a87y-q340','2021-09-23 12:03:22','itm-a9e8-q8fu',3),
('q3o4-ahf32-o2u4','bk-09f3e-95hj','bl-0a87y-q340','2021-09-23 12:03:22','itm-a07vh-aer8',1),
('134lr-oyfo8-3qk4','bk-nov-001','bl-nov-001','2021-11-05 12:00:00','itm-w978-23u4',2),
('bcom-nov-002','bk-nov-002','bl-nov-002','2021-11-20 19:00:00','itm-cx12-998',4),
('bcom-oct-01','bk-oct-01','bl-oct-01','2021-10-15 10:00:00','itm-w978-23u4',6),
('bcom-nov-003','bk-09f3e-95hk','bl-nov-003','2021-11-05 11:30:00','itm-a9e8-q8fu',10);
