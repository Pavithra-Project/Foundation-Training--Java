CREATE DATABASE BankBranchDB;
USE BankBranchDB;
CREATE TABLE Customer (
    customer_id INT AUTO_INCREMENT PRIMARY KEY,
    customer_code VARCHAR(10) UNIQUE NOT NULL,
    customer_name VARCHAR(100) NOT NULL,
    address VARCHAR(150) NOT NULL
);
CREATE TABLE Relationship_Manager (
    manager_id INT AUTO_INCREMENT PRIMARY KEY,
    manager_code VARCHAR(10) UNIQUE NOT NULL,
    manager_name VARCHAR(100) NOT NULL
);
CREATE TABLE Branch (
    branch_id INT AUTO_INCREMENT PRIMARY KEY,
    branch_code VARCHAR(10) UNIQUE NOT NULL,
    branch_name VARCHAR(100) NOT NULL,
    branch_address VARCHAR(150) NOT NULL,
    manager_id INT UNIQUE,

    CONSTRAINT fk_branch_manager
    FOREIGN KEY (manager_id)
    REFERENCES Relationship_Manager(manager_id)
);
CREATE TABLE Account_Type (
    account_type_id INT AUTO_INCREMENT PRIMARY KEY,
    account_type VARCHAR(30) UNIQUE NOT NULL,

    CONSTRAINT chk_account_type
    CHECK (
        account_type IN (
            'Savings',
            'Current',
            'Salary',
            'Fixed Deposit'
        )
    )
);
CREATE TABLE Bank_Account (
    account_id INT AUTO_INCREMENT PRIMARY KEY,
    account_no VARCHAR(20) UNIQUE NOT NULL,
    customer_id INT NOT NULL,
    branch_id INT NOT NULL,
    account_type_id INT NOT NULL,
    balance DECIMAL(15,2) NOT NULL,
    opened_date DATE NOT NULL,

    CONSTRAINT chk_balance
    CHECK (balance >= 0),

    CONSTRAINT fk_account_customer
    FOREIGN KEY (customer_id)
    REFERENCES Customer(customer_id),

    CONSTRAINT fk_account_branch
    FOREIGN KEY (branch_id)
    REFERENCES Branch(branch_id),

    CONSTRAINT fk_account_type
    FOREIGN KEY (account_type_id)
    REFERENCES Account_Type(account_type_id)
);
SHOW TABLES;

DESC Customer;
DESC Relationship_Manager;
DESC Branch;
DESC Account_Type;
DESC Bank_Account;

-- task3-------------------------------------------

CREATE TABLE test_delete (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(50)
);

CREATE TABLE test_truncate (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(50)
);

CREATE TABLE test_drop (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(50)
);

INSERT INTO test_delete (name)
VALUES ('Pavi'), ('Priya'), ('Kavin');

INSERT INTO test_truncate (name)
VALUES ('Pavi'), ('Priya'), ('Kavin');

INSERT INTO test_drop (name)
VALUES ('Pavi'), ('Priya'), ('Kavin');

SELECT * FROM test_delete;
SELECT * FROM test_truncate;
SELECT * FROM test_drop;

SET SQL_SAFE_UPDATES = 0;
DELETE FROM test_delete;
SELECT * FROM test_delete;

INSERT INTO test_delete (name)
VALUES ('Siva');

SELECT * FROM test_delete;

START TRANSACTION;
DELETE FROM test_delete;
SELECT * FROM test_delete;
ROLLBACK;
SELECT * FROM test_delete;

SELECT * FROM test_truncate;
TRUNCATE TABLE test_truncate;
SELECT * FROM test_truncate;

INSERT INTO test_truncate (name)
VALUES ('Pavi');

SELECT * FROM test_truncate;

START TRANSACTION;

TRUNCATE TABLE test_truncate;

ROLLBACK;

SELECT * FROM test_truncate;

SELECT * FROM test_drop;
DROP TABLE test_drop;
SHOW TABLES;
CREATE TABLE test_drop (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(50)
);
INSERT INTO test_drop (name)
VALUES ('Pavi');

SELECT * FROM test_drop;
START TRANSACTION;

DROP TABLE test_drop;

ROLLBACK;

SHOW TABLES;

-- task4--------------------------------------------------------

USE BankBranchDB;

INSERT INTO Customer
(customer_code, customer_name, address)
VALUES
('C101','Arun','Madurai'),
('C102','Priya','Coimbatore'),
('C103','Kavin','Chennai'),
('C104','Divya','Trichy'),
('C105','Rahul','Salem'),
('C106','Sneha','Erode'),
('C107','Vignesh','Tirunelveli'),
('C108','Nisha','Madurai'),
('C109','Sanjay','Coimbatore'),
('C110','Meena','Chennai');

INSERT INTO Relationship_Manager
(manager_code, manager_name)
VALUES
('M01','Ravi'),
('M02','Kumar'),
('M03','Suresh'),
('M04','Priya'),
('M05','Karthik');

INSERT INTO Branch
(branch_code, branch_name, branch_address, manager_id)
VALUES
('B01','Madurai','Madurai',1),
('B02','Coimbatore','Coimbatore',2),
('B03','Chennai','Chennai',3),
('B04','Trichy','Trichy',4),
('B05','Salem','Salem',5);

INSERT INTO Account_Type (account_type)
VALUES
('Savings'),
('Current'),
('Salary'),
('Fixed Deposit');

INSERT INTO Bank_Account
(account_no, customer_id, branch_id,
 account_type_id, balance, opened_date)
VALUES
('100001',1,1,1,25000.00,'2026-01-15'),
('100002',2,2,2,50000.00,'2026-02-10'),
('100003',3,3,1,15000.00,'2026-03-05'),
('100004',4,4,3,35000.00,'2026-04-20'),
('100005',5,5,4,100000.00,'2026-05-12'),
('100006',6,2,1,45000.00,'2026-07-18'),
('100007',7,3,2,75000.00,'2026-08-22'),
('100008',8,1,3,30000.00,'2026-10-08'),
('100009',9,2,1,60000.00,'2026-11-15'),
('100010',10,3,4,120000.00,'2026-12-05');

SELECT * FROM Customer;
SELECT * FROM Relationship_Manager;
SELECT * FROM Branch;
SELECT * FROM Account_Type;
SELECT * FROM Bank_Account;

UPDATE Bank_Account
SET balance = 30000
WHERE account_no = '100001';
SELECT *
FROM Bank_Account
WHERE account_no = '100001';

DELETE FROM Bank_Account
WHERE account_no = '100010';
SELECT *
FROM Bank_Account;

SELECT *
FROM Bank_Account
WHERE opened_date >= '2026-07-01'
AND opened_date < '2026-10-01'
AND balance > 40000;

SELECT *
FROM Bank_Account
WHERE account_type_id = 1
OR account_type_id = 2;

SELECT *
FROM Bank_Account
WHERE account_type_id IN (1, 2, 3);

SELECT *
FROM Bank_Account
WHERE balance BETWEEN 30000 AND 75000;

SELECT *
FROM Bank_Account
WHERE account_no LIKE '10000%';

-- task 5-------------------------------------------------------------------

ALTER TABLE Customer
ADD COLUMN kyc_status VARCHAR(20) DEFAULT 'Pending';
DESC Customer;

SELECT * FROM Customer;

UPDATE Customer
SET kyc_status = 'Verified'
WHERE customer_code = 'C101';

RENAME TABLE Relationship_Manager TO Bank_Manager;
SHOW TABLES;
SELECT * FROM Bank_Manager;

ALTER TABLE Bank_Account
DROP CHECK chk_balance;

SHOW CREATE TABLE Bank_Account;