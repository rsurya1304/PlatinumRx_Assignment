-- =========================================
-- STEP 1: RESET DATABASE
-- =========================================
DROP DATABASE IF EXISTS assignment_db;
CREATE DATABASE assignment_db;
USE assignment_db;

-- =========================================
-- STEP 2: CREATE TABLES
-- =========================================

CREATE TABLE users (
    user_id VARCHAR(50) PRIMARY KEY,
    name VARCHAR(100),
    phone_number VARCHAR(20),
    mail_id VARCHAR(100),
    billing_address TEXT
);

CREATE TABLE bookings (
    booking_id VARCHAR(50) PRIMARY KEY,
    booking_date DATETIME,
    room_no VARCHAR(50),
    user_id VARCHAR(50)
);

CREATE TABLE items (
    item_id VARCHAR(50) PRIMARY KEY,
    item_name VARCHAR(100),
    item_rate INT
);

CREATE TABLE booking_commercials (
    id VARCHAR(50) PRIMARY KEY,
    booking_id VARCHAR(50),
    bill_id VARCHAR(50),
    bill_date DATETIME,
    item_id VARCHAR(50),
    item_quantity FLOAT
);

-- =========================================
-- STEP 3: INSERT DATA (VERY IMPORTANT)
-- =========================================

INSERT INTO users VALUES 
('u1','John Doe','9999999999','john@example.com','Address1'),
('u2','Alice','8888888888','alice@example.com','Address2'),
('u3','David','7777777777','david@example.com','Address3'),
('u4','Emma','6666666666','emma@example.com','Address4');

INSERT INTO bookings VALUES
('b1','2021-11-10 10:00:00','R1','u1'),
('b2','2021-10-05 09:00:00','R2','u2'),
('b3','2021-11-15 14:00:00','R3','u3'),
('b4','2021-10-20 16:00:00','R4','u4');

INSERT INTO items VALUES
('i1','Food',100),
('i2','Drink',50),
('i3','Snacks',30),
('i4','Dessert',80);

INSERT INTO booking_commercials VALUES
('c1','b1','bill1','2021-11-10 12:00:00','i1',2),
('c2','b2','bill2','2021-10-05 11:00:00','i2',10),
('c3','b3','bill3','2021-11-15 16:00:00','i3',5),
('c4','b4','bill4','2021-10-20 18:00:00','i4',3);