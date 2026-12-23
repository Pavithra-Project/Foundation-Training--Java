CREATE DATABASE InsuranceDB;
USE InsuranceDB;
CREATE TABLE customers (
    customer_id INT PRIMARY KEY AUTO_INCREMENT,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100),
    city VARCHAR(50),
    date_of_birth DATE
);
CREATE TABLE agents (
    agent_id INT PRIMARY KEY AUTO_INCREMENT,
    agent_name VARCHAR(100) NOT NULL,
    city VARCHAR(50)
);
CREATE TABLE products (
    product_id INT PRIMARY KEY AUTO_INCREMENT,
    product_name VARCHAR(100) NOT NULL,
    product_type VARCHAR(50)
);
CREATE TABLE policies (
    policy_id INT PRIMARY KEY AUTO_INCREMENT,
    policy_number VARCHAR(30) UNIQUE NOT NULL,
    customer_id INT NOT NULL,
    product_id INT NOT NULL,
    agent_id INT NOT NULL,
    start_date DATE NOT NULL,
    expiry_date DATE NOT NULL,
    policy_status VARCHAR(20) DEFAULT 'ACTIVE',

    FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id),
    FOREIGN KEY (agent_id) REFERENCES agents(agent_id)
);
CREATE TABLE premiums (
    premium_id INT PRIMARY KEY AUTO_INCREMENT,
    policy_id INT NOT NULL,
    premium_amount DECIMAL(10,2) NOT NULL,
    payment_date DATE,
    payment_status VARCHAR(20),

    FOREIGN KEY (policy_id) REFERENCES policies(policy_id)
);
CREATE TABLE claims (
    claim_id INT PRIMARY KEY AUTO_INCREMENT,
    policy_id INT NOT NULL,
    claim_amount DECIMAL(10,2) NOT NULL,
    claim_date DATE,
    claim_status VARCHAR(20),

    FOREIGN KEY (policy_id) REFERENCES policies(policy_id)
);
INSERT INTO customers
(first_name, last_name, email, city, date_of_birth)
VALUES
('Arun', 'Kumar', 'arun@gmail.com', 'Chennai', '1995-05-10'),
('Priya', 'Sharma', 'priya@gmail.com', 'Madurai', '1988-08-15'),
('Karthik', 'Raj', 'karthik@gmail.com', 'Coimbatore', '2000-03-20'),
('Divya', 'Suresh', 'divya@gmail.com', 'Salem', '1975-11-25'),
('Rahul', 'Raj', 'rahul@gmail.com', 'Chennai', '1992-01-12'),
('Sneha', 'Ravi', 'sneha@gmail.com', 'Madurai', '1980-06-18'),
('Vijay', 'Kumar', 'vijay@gmail.com', 'Coimbatore', '2003-09-05'),
('Meena', 'Devi', 'meena@gmail.com', 'Salem', '1968-12-30'),
('Ajay', 'Kumar', 'ajay@gmail.com', 'Chennai', '1998-04-14'),
('Nisha', 'Raj', 'nisha@gmail.com', 'Madurai', '1985-07-22');

INSERT INTO agents (agent_name, city)
VALUES
('Ramesh', 'Chennai'),
('Suresh', 'Madurai'),
('Anitha', 'Coimbatore'),
('Priya', 'Salem'),
('Vignesh', 'Chennai'),
('Kavitha', 'Madurai');

INSERT INTO products (product_name, product_type)
VALUES
('Life Insurance', 'Life'),
('Health Insurance', 'Health'),
('Vehicle Insurance', 'Vehicle'),
('Home Insurance', 'Property'),
('Travel Insurance', 'Travel');

INSERT INTO policies
(policy_number, customer_id, product_id, agent_id,
 start_date, expiry_date, policy_status)
VALUES
('POL1001', 1, 1, 1, '2026-01-01', '2027-01-05', 'ACTIVE'),
('POL1002', 1, 2, 2, '2026-03-01', '2027-01-15', 'ACTIVE'),
('POL1003', 2, 1, 3, '2026-02-10', '2027-06-10', 'ACTIVE'),
('POL1004', 2, 3, 1, '2026-04-01', '2027-02-10', 'ACTIVE'),
('POL1005', 3, 2, 4, '2026-01-15', '2026-12-30', 'ACTIVE'),
('POL1006', 4, 4, 5, '2026-05-01', '2027-05-01', 'ACTIVE'),
('POL1007', 5, 3, 2, '2026-06-01', '2027-01-20', 'ACTIVE'),
('POL1008', 6, 1, 3, '2026-02-01', '2027-08-15', 'ACTIVE'),
('POL1009', 7, 5, 4, '2026-03-15', '2027-03-15', 'ACTIVE'),
('POL1010', 8, 2, 5, '2026-01-10', '2026-11-10', 'EXPIRED'),
('POL1011', 9, 4, 1, '2026-07-01', '2027-01-10', 'ACTIVE'),
('POL1012', 10, 5, 6, '2026-08-01', '2027-09-01', 'ACTIVE'),
('POL1013', 3, 1, 2, '2026-09-01', '2027-01-25', 'ACTIVE'),
('POL1014', 5, 2, 3, '2026-10-01', '2027-04-01', 'ACTIVE'),
('POL1015', 7, 3, 4, '2026-11-01', '2027-07-01', 'ACTIVE');

INSERT INTO premiums
(policy_id, premium_amount, payment_date, payment_status)
VALUES
(1, 15000, '2026-01-01', 'PAID'),
(2, 12000, '2026-03-01', 'PAID'),
(3, 18000, '2026-02-10', 'PAID'),
(4, 10000, '2026-04-01', 'PAID'),
(5, 14000, '2026-01-15', 'PAID'),
(6, 20000, '2026-05-01', 'PAID'),
(7, 9000, '2026-06-01', 'PAID'),
(8, 16000, '2026-02-01', 'PAID'),
(9, 8000, '2026-03-15', 'PAID'),
(10, 11000, '2026-01-10', 'PAID'),
(11, 22000, '2026-07-01', 'PAID'),
(12, 7000, '2026-08-01', 'PAID'),
(13, 13000, '2026-09-01', 'PAID'),
(14, 17000, '2026-10-01', 'PAID'),
(15, 19000, '2026-11-01', 'PAID');

INSERT INTO claims
(policy_id, claim_amount, claim_date, claim_status)
VALUES
(1, 5000, '2026-03-10', 'APPROVED'),
(2, 8000, '2026-04-15', 'APPROVED'),
(3, 12000, '2026-05-20', 'APPROVED'),
(4, 3000, '2026-06-10', 'PENDING'),
(5, 10000, '2026-07-01', 'APPROVED'),
(6, 15000, '2026-08-05', 'REJECTED'),
(7, 4000, '2026-09-10', 'APPROVED'),
(8, 14000, '2026-10-12', 'APPROVED'),
(11, 6000, '2026-11-15', 'PENDING'),
(13, 9000, '2026-12-01', 'APPROVED');


select * from policies where expiry_date
between curdate() and date_add(curdate(),interval 30 day);

select p.product_name,sum(pr.premium_amount)as tot_premium
from products p join policies po on 
p.product_id=po.product_id
join premiums pr on  po.policy_id=pr.policy_id group by product_name;

select c.customer_id,c.first_name,count(p.policy_status) as  total_policies 
from customers c join policies p on
c.customer_id=p.customer_id 
where p.policy_status='ACTIVE' 
group by c.customer_id, c.first_name having count(p.policy_id)>1;

SELECT p.product_name,
       ROUND(SUM(c.claim_amount) / SUM(pr.premium_amount) * 100, 2) AS claim_ratio
FROM products p
JOIN policies po ON p.product_id = po.product_id
JOIN premiums pr ON po.policy_id = pr.policy_id
JOIN claims c ON po.policy_id = c.policy_id
GROUP BY p.product_name;

select po.* from policies po
left join claims c on po.policy_id=c.policy_id
where c.claim_id is null;

SELECT
    CASE
        WHEN TIMESTAMPDIFF(YEAR, c.date_of_birth, CURDATE()) < 30 THEN 'Below 30'
        WHEN TIMESTAMPDIFF(YEAR, c.date_of_birth, CURDATE()) BETWEEN 30 AND 50 THEN '30-50'
        ELSE 'Above 50'
    END AS age_band,
    AVG(pr.premium_amount) AS average_premium
FROM customers c
JOIN policies po ON c.customer_id = po.customer_id
JOIN premiums pr ON po.policy_id = pr.policy_id
GROUP BY age_band;

SELECT
    DATE_FORMAT(start_date, '%Y-%m') AS policy_month,
    COUNT(*) AS total_policies
FROM policies
GROUP BY policy_month
ORDER BY policy_month;

SELECT a.agent_id,
       a.agent_name,
       SUM(pr.premium_amount) AS total_premium
FROM agents a
JOIN policies po ON a.agent_id = po.agent_id
JOIN premiums pr ON po.policy_id = pr.policy_id
GROUP BY a.agent_id, a.agent_name
ORDER BY total_premium DESC
LIMIT 5;

---- task2-----------------------------------------------------------------------------------------------------------------------------------------------------

select concat(first_name,' ',last_name) as cust_name ,
timestampdiff(year,date_of_birth,curdate()) as age,
case
when timestampdiff(year,date_of_birth,curdate()) <30
then "below 30"
when timestampdiff(year,date_of_birth,curdate())<=50
then "30-50"
else 'Above 50'
    end as age_band
FROM customers;

SELECT
    CONCAT('*****', SUBSTRING(policy_number, 6)) AS masked_policy_number
FROM policies;
SELECT
    policy_number,
    expiry_date,
    DATE_ADD(expiry_date, INTERVAL 30 DAY) AS extended_date,
    DATEDIFF(expiry_date, CURDATE()) AS days_remaining
FROM policies;


select p.product_name,sum(c.claim_amount)as tot_claim,
sum(pr.premium_amount)as tot_premium,
round(sum(c.claim_amount)/sum(pr.premium_amount)*100,2)
as claim_ratio
from products p join policies po on p.product_id=po.product_id
join premiums pr on po.policy_id=pr.policy_id
JOIN claims c ON po.policy_id = c.policy_id
group by p.product_id,p.product_name having claim_ratio>=60;

--- task4 ------------------------------------------------------------------------------------------------------

SELECT p.product_name,
       SUM(pr.premium_amount) AS total_premium
FROM products p
INNER JOIN policies po ON p.product_id = po.product_id
INNER JOIN premiums pr ON po.policy_id = pr.policy_id
GROUP BY p.product_name;

SELECT po.policy_number
FROM policies po
LEFT JOIN claims c ON po.policy_id = c.policy_id
WHERE c.claim_id IS NULL;

SELECT p.product_name,
       a.agent_name
FROM products p
CROSS JOIN agents a;