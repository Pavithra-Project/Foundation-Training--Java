CREATE DATABASE HospitalDB;

USE HospitalDB;
CREATE TABLE Patient (
    patient_id INT PRIMARY KEY AUTO_INCREMENT,
    patient_name VARCHAR(100) NOT NULL,
    address VARCHAR(200) NOT NULL
);
CREATE TABLE Department (
    department_id INT PRIMARY KEY AUTO_INCREMENT,
    department_name VARCHAR(100) NOT NULL UNIQUE
);
CREATE TABLE Doctor (
    doctor_id INT PRIMARY KEY AUTO_INCREMENT,
    doctor_name VARCHAR(100) NOT NULL,
    department_id INT NOT NULL,

    CONSTRAINT fk_doctor_department
    FOREIGN KEY (department_id)
    REFERENCES Department(department_id)
);
CREATE TABLE Visit (
    visit_id INT PRIMARY KEY AUTO_INCREMENT,
    patient_id INT NOT NULL,
    doctor_id INT NOT NULL,
    visit_date DATE NOT NULL,
    diagnosis VARCHAR(200),
    prescription VARCHAR(200),
    status VARCHAR(20) NOT NULL DEFAULT 'OPEN',

    CONSTRAINT chk_visit_date
    CHECK (
        visit_date BETWEEN '1900-01-01' AND '2100-12-31'
    ),

    CONSTRAINT chk_visit_status
    CHECK (status IN ('OPEN', 'CLOSED', 'CANCELLED')),

    CONSTRAINT fk_visit_patient
    FOREIGN KEY (patient_id) REFERENCES Patient(patient_id),

    CONSTRAINT fk_visit_doctor
    FOREIGN KEY (doctor_id) REFERENCES Doctor(doctor_id)
);
CREATE TABLE Billing (
    bill_id INT PRIMARY KEY AUTO_INCREMENT,
    visit_id INT NOT NULL UNIQUE,
    bill_amount DECIMAL(10,2) NOT NULL,

    CONSTRAINT chk_bill_amount
    CHECK (bill_amount >= 0),

    CONSTRAINT fk_billing_visit
    FOREIGN KEY (visit_id)
    REFERENCES Visit(visit_id)
);
SHOW TABLES;
DESC Patient;
DESC Department;
DESC Doctor;
DESC Visit;
DESC Billing;
INSERT INTO Patient (patient_name, address)
VALUES ('Arun', 'Chennai');

INSERT INTO Department (department_name)
VALUES ('Cardiology');

INSERT INTO Doctor (doctor_name, department_id)
VALUES ('Dr. Kumar', 1);

INSERT INTO Visit
(patient_id, doctor_id, visit_date, diagnosis)
VALUES
(1, 1, '2026-12-20', 'Heart Pain');

SELECT * FROM Visit;

INSERT INTO Billing (visit_id, bill_amount)
VALUES (1, -500);
INSERT INTO Visit
(patient_id, doctor_id, visit_date)
VALUES (1, 1, '1800-01-01');

-- task 3 ---------------------------------------------------------------------------------------

CREATE TABLE Patient_Details (
    patient_id INT PRIMARY KEY AUTO_INCREMENT,
    patient_name VARCHAR(100) NOT NULL,
    address VARCHAR(200)
);
INSERT INTO Patient_Details (patient_name, address)
VALUES
('Arun', 'Chennai'),
('Priya', 'Madurai'),
('Kavin', 'Coimbatore');
SELECT * FROM Patient_Details;

RENAME TABLE Patient_Details TO Patient_Info;
SHOW TABLES;
SELECT * FROM Patient_Info;

CREATE DATABASE HospitalTest;
SHOW DATABASES;
DROP DATABASE HospitalTest;
SHOW DATABASES;

CREATE DATABASE HospitalTest;
USE HospitalTest;
SHOW DATABASES;
CREATE TABLE Patient (
    patient_id INT PRIMARY KEY,
    patient_name VARCHAR(100)
);
SHOW TABLES;

-- task 4----------------------------------------------------------------------------------------------------

DROP DATABASE HospitalDB;

CREATE DATABASE HospitalDB;

USE HospitalDB;
USE HospitalDB;

CREATE TABLE Patient (
    patient_id INT PRIMARY KEY AUTO_INCREMENT,
    patient_name VARCHAR(100) NOT NULL,
    address VARCHAR(200) NOT NULL
);

CREATE TABLE Department (
    department_id INT PRIMARY KEY AUTO_INCREMENT,
    department_name VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE Doctor (
    doctor_id INT PRIMARY KEY AUTO_INCREMENT,
    doctor_name VARCHAR(100) NOT NULL,
    department_id INT NOT NULL,
    CONSTRAINT fk_doctor_department
    FOREIGN KEY (department_id)
    REFERENCES Department(department_id)
);

CREATE TABLE Visit (
    visit_id INT PRIMARY KEY AUTO_INCREMENT,
    patient_id INT NOT NULL,
    doctor_id INT NOT NULL,
    visit_date DATE NOT NULL,
    diagnosis VARCHAR(200),
    prescription VARCHAR(200),
    status VARCHAR(20) NOT NULL DEFAULT 'OPEN',
    CONSTRAINT chk_visit_date
    CHECK (visit_date BETWEEN '1900-01-01' AND '2100-12-31'),
    CONSTRAINT chk_visit_status
    CHECK (status IN ('OPEN', 'CLOSED', 'CANCELLED')),
    FOREIGN KEY (patient_id) REFERENCES Patient(patient_id),
    FOREIGN KEY (doctor_id) REFERENCES Doctor(doctor_id)
);

CREATE TABLE Billing (
    bill_id INT PRIMARY KEY AUTO_INCREMENT,
    visit_id INT NOT NULL UNIQUE,
    bill_amount DECIMAL(10,2) NOT NULL,
    CONSTRAINT chk_bill_amount CHECK (bill_amount >= 0),
    FOREIGN KEY (visit_id) REFERENCES Visit(visit_id)
);

SHOW TABLES;


USE HospitalDB;

INSERT INTO Department (department_name)
VALUES
('Cardiology'),
('Neurology'),
('Orthopedics'),
('Dermatology');

INSERT INTO Patient (patient_name, address)
VALUES
('Arun', 'Chennai'),
('Priya', 'Madurai'),
('Kavin', 'Coimbatore'),
('Divya', 'Trichy'),
('Naveen', 'Salem');

INSERT INTO Doctor (doctor_name, department_id)
VALUES
('Dr. Kumar', 1),
('Dr. Ravi', 2),
('Dr. Suresh', 3),
('Dr. Meena', 4);

INSERT INTO Visit
(patient_id, doctor_id, visit_date, diagnosis, prescription)
VALUES
(1, 1, '2026-12-01', 'Heart Pain', 'ECG'),
(2, 2, '2026-12-02', 'Headache', 'Tablets'),
(1, 1, '2026-12-05', 'BP', 'Medicine'),
(3, 3, '2026-12-06', 'Leg Pain', 'Tablets'),
(4, 4, '2026-12-08', 'Skin Allergy', 'Cream'),
(2, 2, '2026-12-12', 'Migraine', 'Medicine'),
(5, 3, '2026-12-15', 'Knee Pain', 'X-Ray'),
(4, 4, '2026-12-18', 'Acne', 'Ointment');

INSERT INTO Billing (visit_id, bill_amount)
VALUES
(1, 1500),
(2, 800),
(3, 1200),
(4, 1000),
(5, 600),
(6, 900),
(7, 1800),
(8, 500);

SELECT * FROM Patient;
SELECT * FROM Department;
SELECT * FROM Doctor;
SELECT * FROM Visit;
SELECT * FROM Billing;

UPDATE Patient
SET address = 'Bangalore'
WHERE patient_id = 1;

UPDATE Visit
SET status = 'CLOSED'
WHERE visit_id = 1;

UPDATE Billing
SET bill_amount = 1800
WHERE bill_id = 1;

SELECT * FROM Patient;
SELECT * FROM Visit;
SELECT * FROM Billing;

DELETE FROM Billing
WHERE visit_id = 8;

DELETE FROM Visit
WHERE visit_id = 8;

SELECT * FROM Billing;
SELECT * FROM Visit;

SELECT *
FROM Patient
WHERE patient_id IN (1, 2, 3, 4, 5);

SELECT *
FROM Visit
WHERE visit_date BETWEEN '2026-12-01' AND '2026-12-31';

SELECT * FROM Doctor
WHERE department_id = 1;

SELECT * FROM Doctor
WHERE department_id = 2;

SELECT * FROM Doctor
WHERE department_id = 3;

SELECT * FROM Doctor
WHERE department_id = 4;

SELECT * FROM Department;
