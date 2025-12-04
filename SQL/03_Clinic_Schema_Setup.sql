-- 03_Clinic_Schema_Setup.sql
-- Schema and sample data for Clinic Management System

DROP TABLE IF EXISTS expenses;
DROP TABLE IF EXISTS clinic_sales;
DROP TABLE IF EXISTS customer;
DROP TABLE IF EXISTS clinics;

CREATE TABLE clinics (
    cid VARCHAR PRIMARY KEY,
    clinic_name VARCHAR,
    city VARCHAR,
    state VARCHAR,
    country VARCHAR
);

CREATE TABLE customer (
    uid VARCHAR PRIMARY KEY,
    name VARCHAR,
    mobile VARCHAR
);

CREATE TABLE clinic_sales (
    oid VARCHAR PRIMARY KEY,
    uid VARCHAR REFERENCES customer(uid),
    cid VARCHAR REFERENCES clinics(cid),
    amount NUMERIC,
    datetime TIMESTAMP,
    sales_channel VARCHAR
);

CREATE TABLE expenses (
    eid VARCHAR PRIMARY KEY,
    cid VARCHAR REFERENCES clinics(cid),
    description VARCHAR,
    amount NUMERIC,
    datetime TIMESTAMP
);

-- Sample clinics
INSERT INTO clinics VALUES
('cnc-0100001','XYZ Clinic','Mumbai','Maharashtra','India'),
('cnc-0100002','ABC Clinic','Pune','Maharashtra','India'),
('cnc-0100003','QRS Clinic','Bengaluru','Karnataka','India');

-- Sample customers
INSERT INTO customer VALUES
('cust-001','Jon Doe','97XXXXXXXX'),
('cust-002','Sara Khan','98XXXXXXXX'),
('cust-003','Ravi Kumar','99XXXXXXXX');

-- Sample sales
INSERT INTO clinic_sales VALUES
('ord-00100-00100','cust-001','cnc-0100001',24999,'2021-09-23 12:03:22','online'),
('ord-00100-00101','cust-002','cnc-0100001',5000,'2021-09-15 09:00:00','walk-in'),
('ord-00100-00102','cust-003','cnc-0100002',15000,'2021-09-23 14:00:00','referral'),
('ord-2021-10-001','cust-001','cnc-0100003',10000,'2021-10-10 11:00:00','online'),
('ord-2021-09-005','cust-002','cnc-0100002',2000,'2021-09-05 10:00:00','walk-in');

-- Sample expenses
INSERT INTO expenses VALUES
('exp-0100-00100','cnc-0100001','first-aid supplies',557,'2021-09-23 07:36:48'),
('exp-0100-00101','cnc-0100001','rent',5000,'2021-09-01 00:00:00'),
('exp-0100-00102','cnc-0100002','staff_salary',3000,'2021-09-30 00:00:00'),
('exp-0100-00103','cnc-0100003','utilities',1200,'2021-10-05 00:00:00');
