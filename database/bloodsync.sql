
CREATE DATABASE bloodsync;

USE bloodsync;

CREATE TABLE blood_donors (
    donor_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    blood_type VARCHAR(5) NOT NULL,
    city VARCHAR(100) NOT NULL,
    contact VARCHAR(10) NOT NULL UNIQUE,
    blood_unit INT DEFAULT 0
);

CREATE TABLE blood_requests (
    request_id INT AUTO_INCREMENT PRIMARY KEY,
    hospital_name VARCHAR(150) NOT NULL,
    blood_type VARCHAR(5) NOT NULL,
    urgency vARCHAR(10) NOT NULL,
    request_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    status VARCHAR(10) DEFAULT 'Pending',
    requested_units INT
);

CREATE TABLE blood_stock (
    blood_type VARCHAR(5) PRIMARY KEY,
    available_units INT DEFAULT 0,
    donated_units INT DEFAULT 0,
    total_units INT DEFAULT 0
);

INSERT INTO blood_stock (blood_type) VALUES 
('A+'),
('A-'),
('B+'),
('B-'),
('O+'),
('O-'),
('AB+'),
('AB-');