CREATE DATABASE IF NOT EXISTS dormitory_db CHARACTER SET utf8mb4;
USE dormitory_db;

CREATE TABLE IF NOT EXISTS rooms (
    id INT AUTO_INCREMENT PRIMARY KEY,
    room_no VARCHAR(30) NOT NULL UNIQUE,
    rate DECIMAL(10,2) NOT NULL
);

CREATE TABLE IF NOT EXISTS tenants (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(150) NOT NULL UNIQUE,
    phone VARCHAR(30),
    room_id INT NOT NULL,
    FOREIGN KEY(room_id) REFERENCES rooms(id)
);

CREATE TABLE IF NOT EXISTS rents (
    id INT AUTO_INCREMENT PRIMARY KEY,
    tenant_id INT NOT NULL,
    billing_month DATE NOT NULL,
    amount DECIMAL(10,2) NOT NULL,
    paid DECIMAL(10,2) NOT NULL DEFAULT 0,
    UNIQUE(tenant_id,billing_month),
    FOREIGN KEY(tenant_id) REFERENCES tenants(id) ON DELETE CASCADE
);

CREATE TABLE IF NOT EXISTS tickets (
    id INT AUTO_INCREMENT PRIMARY KEY,
    tenant_id INT NOT NULL,
    issue VARCHAR(500) NOT NULL,
    status ENUM('Open','In progress','Resolved') DEFAULT 'Open',
    FOREIGN KEY(tenant_id) REFERENCES tenants(id) ON DELETE CASCADE
);

CREATE TABLE IF NOT EXISTS rules (
    id INT AUTO_INCREMENT PRIMARY KEY,
    rule_text VARCHAR(500) NOT NULL
);

INSERT IGNORE INTO rooms VALUES (1,'101',2500),
    (2,'102',2800),
    (3,'103',3000),
    (4,'104',2500),
    (5,'105',2800);

INSERT IGNORE INTO tenants VALUES (1,'Ana Reyes','ana@example.com','09000000001',1),
    (2,'Ben Cruz','ben@example.com','09000000002',1),
    (3,'Carla Santos','carla@example.com','09000000003',2),
    (4,'Dan Garcia','dan@example.com','09000000004',2),
    (5,'Ella Ramos','ella@example.com','09000000005',3),
    (6,'Francis Lim','francis@example.com','09000000006',3),
    (7,'Grace Flores','grace@example.com','09000000007',4),
    (8,'Hugo Diaz','hugo@example.com','09000000008',4),
    (9,'Ivy Mendoza','ivy@example.com','09000000009',5),
    (10,'Joel Torres','joel@example.com','09000000010',5);

INSERT IGNORE INTO rents(tenant_id,billing_month,amount,paid) SELECT t.id,DATE_FORMAT(CURRENT_DATE,'%Y-%m-01'),r.rate,CASE WHEN t.id<=3 THEN r.rate WHEN t.id<=6 THEN 1000 ELSE 0 END FROM tenants t JOIN rooms r ON r.id=t.room_id;

INSERT IGNORE INTO tickets VALUES(1,1,'Leaking faucet','Open'),
    (2,4,'Broken light','In progress');

INSERT IGNORE INTO rules VALUES(1,'Keep shared areas clean.'),
    (2,'Observe quiet hours after 10 PM.');
