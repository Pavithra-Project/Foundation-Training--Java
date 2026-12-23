CREATE DATABASE bank_db;
USE bank_db;
CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(50),
    city VARCHAR(50)
);
CREATE TABLE branches (
    branch_id INT PRIMARY KEY,
    branch_name VARCHAR(50),
    city VARCHAR(50)
);
CREATE TABLE loans (
    loan_id INT PRIMARY KEY,
    customer_id INT,
    branch_id INT,
    loan_amount DECIMAL(12,2),
    loan_date DATE,
    total_instalments INT,
    paid_instalments INT,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
    FOREIGN KEY (branch_id) REFERENCES branches(branch_id)
);
CREATE TABLE repayments (
    repayment_id INT PRIMARY KEY,
    loan_id INT,
    repayment_date DATE,
    amount DECIMAL(10,2),
    FOREIGN KEY (loan_id) REFERENCES loans(loan_id)
);
CREATE TABLE guarantors (
    guarantor_id INT PRIMARY KEY,
    loan_id INT,
    customer_id INT,
    FOREIGN KEY (loan_id) REFERENCES loans(loan_id),
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);
INSERT INTO customers VALUES
(1, 'Arun', 'Chennai'),
(2, 'Priya', 'Madurai'),
(3, 'Karthik', 'Coimbatore'),
(4, 'Divya', 'Salem'),
(5, 'Rahul', 'Trichy'),
(6, 'Meena', 'Chennai');
INSERT INTO branches VALUES
(101, 'Chennai Main', 'Chennai'),
(102, 'Madurai Main', 'Madurai'),
(103, 'Coimbatore Main', 'Coimbatore'),
(104, 'Salem Main', 'Salem'),
(105, 'Trichy Main', 'Trichy');
INSERT INTO loans VALUES
(1001, 1, 101, 500000, '2026-01-10', 24, 18),
(1002, 2, 102, 300000, '2026-02-15', 24, 20),
(1003, 3, 103, 700000, '2026-03-10', 36, 25),
(1004, 1, 102, 400000, '2026-04-05', 24, 15),
(1005, 4, 104, 250000, '2026-05-12', 12, 8),
(1006, 5, 101, 800000, '2026-06-20', 36, 20),
(1007, 2, 103, 350000, '2026-07-15', 24, 18),
(1008, 3, 101, 600000, '2026-08-10', 36, 22);
INSERT INTO repayments VALUES
(1, 1001, '2026-10-01', 20000),
(2, 1001, '2026-11-01', 20000),
(3, 1002, '2026-11-15', 15000),
(4, 1003, '2026-09-10', 25000),
(5, 1004, '2026-10-20', 18000),
(6, 1005, '2026-12-01', 12000),
(7, 1006, '2026-08-15', 30000),
(8, 1007, '2026-11-20', 16000),
(9, 1008, '2026-09-25', 22000);
INSERT INTO guarantors VALUES
(1, 1001, 2),
(2, 1002, 1),
(3, 1003, 4),
(4, 1004, 3),
(5, 1005, 1),
(6, 1006, 2),
(7, 1007, 5),
(8, 1008, 1);
SELECT * FROM customers;
SELECT * FROM branches;
SELECT * FROM loans;
SELECT * FROM repayments;
SELECT * FROM guarantors;

select loan_id,customer_id,total_instalments,paid_instalments,
(total_instalments-paid_instalments) as pending 
from loans
where (total_instalments-paid_instalments)>3;

select c.customer_id,c.customer_name,count(distinct l.branch_id)
as total_branches from customers c join
loans l on c.customer_id=l.customer_id 
group by c.customer_id,c.customer_id having count(l.branch_id)>1;

SELECT DISTINCT c.customer_name
FROM guarantors g
INNER JOIN loans l
ON g.customer_id = l.customer_id
INNER JOIN customers c
ON g.customer_id = c.customer_id;

SELECT b.branch_id, b.branch_name
FROM branches b
LEFT JOIN loans l
ON b.branch_id = l.branch_id
WHERE l.loan_id IS NULL;

SELECT c.customer_name, l.loan_id, l.loan_amount
FROM customers c
INNER JOIN loans l
ON c.customer_id = l.customer_id;

SELECT c.customer_name, l.loan_id, l.loan_amount
FROM customers c
LEFT JOIN loans l
ON c.customer_id = l.customer_id;

SELECT b.branch_name, l.loan_id, l.loan_amount
FROM loans l
RIGHT JOIN branches b
ON l.branch_id = b.branch_id;

SELECT l.loan_id, c.customer_name,
       b.branch_name, l.loan_amount
FROM loans l
INNER JOIN customers c
ON l.customer_id = c.customer_id
INNER JOIN branches b
ON l.branch_id = b.branch_id;

SELECT l.loan_id, l.loan_amount,
       r.repayment_date, r.amount
FROM loans l
LEFT JOIN repayments r
ON l.loan_id = r.loan_id;

SELECT l.loan_id, c.customer_name AS guarantor_name
FROM loans l
INNER JOIN guarantors g
ON l.loan_id = g.loan_id
INNER JOIN customers c
ON g.customer_id = c.customer_id;

--- task 2 -------------------------------------------------

SELECT c.customer_name, l.branch_id,
       SUM(l.loan_amount) AS total_exposure
FROM customers c
JOIN loans l ON c.customer_id = l.customer_id
GROUP BY c.customer_id, c.customer_name, l.branch_id
HAVING SUM(l.loan_amount) > (
    SELECT AVG(l2.loan_amount)
    FROM loans l2
    WHERE l2.branch_id = l.branch_id
);

SELECT c.customer_name, l.branch_id,
       SUM(l.loan_amount) AS total_exposure
FROM customers c
JOIN loans l ON c.customer_id = l.customer_id
GROUP BY c.customer_id, c.customer_name, l.branch_id
HAVING SUM(l.loan_amount) > (
    SELECT AVG(l2.loan_amount)
    FROM loans l2
    WHERE l2.branch_id = l.branch_id
);


------------------ task 3 ---------------------------------------------------------------------------------------
SELECT c.customer_id, c.customer_name
FROM customers c
WHERE EXISTS (
    SELECT 1
    FROM loans l
    WHERE l.customer_id = c.customer_id
)
AND NOT EXISTS (
    SELECT 1
    FROM loans l
    JOIN repayments r ON l.loan_id = r.loan_id
    WHERE l.customer_id = c.customer_id
      AND r.repayment_date >= DATE_SUB(CURDATE(), INTERVAL 60 DAY)
);

---------------------- task 4 --------------------------------------

select branch_id,max(loan_amount) as highest_loan
from loans group by branch_id having max(loan_amount)>(
select avg(branch_max) from(
select max(loan_amount) as branch_max from loans
group by branch_id)as branch_avg);

