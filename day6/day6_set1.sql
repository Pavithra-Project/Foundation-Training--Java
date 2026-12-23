create database Retail_Sales;
use  Retail_Sales;
CREATE TABLE customers (
    customer_id INT PRIMARY KEY AUTO_INCREMENT,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE,
    city VARCHAR(50),
    registration_date DATE
);
CREATE TABLE products (
    product_id INT PRIMARY KEY AUTO_INCREMENT,
    product_name VARCHAR(100) NOT NULL,
    category VARCHAR(50),
    unit_price DECIMAL(10,2) NOT NULL
);
CREATE TABLE orders (
    order_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_id INT NOT NULL,
    order_date DATE NOT NULL,
    payment_status VARCHAR(20) DEFAULT 'PENDING',
    payment_date DATE,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);
CREATE TABLE order_items (
    order_item_id INT PRIMARY KEY AUTO_INCREMENT,
    order_id INT NOT NULL,
    product_id INT NOT NULL,
    quantity INT NOT NULL,
    unit_price DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (order_id) REFERENCES orders(order_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);
INSERT INTO customers
(first_name, last_name, email, city, registration_date)
VALUES
('Pavithra', 'V', 'pavithra@gmail.com', 'Coimbatore', '2026-01-10'),
('Arun', 'Kumar', 'arun@gmail.com', 'Chennai', '2026-01-15'),
('Priya', 'Sharma', 'priya@gmail.com', 'Madurai', '2026-02-05'),
('Rahul', 'Raj', 'rahul@gmail.com', 'Coimbatore', '2026-02-12'),
('Divya', 'Suresh', 'divya@gmail.com', 'Chennai', '2026-03-01'),
('Karthik', 'M', 'karthik@gmail.com', 'Madurai', '2026-03-10'),
('Sneha', 'R', 'sneha@gmail.com', 'Salem', '2026-04-01'),
('Vijay', 'K', 'vijay@gmail.com', 'Coimbatore', '2026-04-15');

INSERT INTO products
(product_name, category, unit_price)
VALUES
('Laptop', 'Electronics', 55000.00),
('Mobile Phone', 'Electronics', 25000.00),
('Headphones', 'Electronics', 2000.00),
('Office Chair', 'Furniture', 7500.00),
('Study Table', 'Furniture', 12000.00),
('Notebook', 'Stationery', 100.00),
('Pen Set', 'Stationery', 250.00),
('Backpack', 'Accessories', 1500.00);

INSERT INTO orders
(customer_id, order_date, payment_status, payment_date)
VALUES
(1, '2026-01-05', 'PAID', '2026-01-05'),
(1, '2026-01-15', 'PAID', '2026-01-15'),
(1, '2026-02-10', 'PAID', '2026-02-10'),
(1, '2026-03-05', 'PENDING', NULL),
(1, '2026-04-12', 'PAID', '2026-04-12'),
(2, '2026-01-08', 'PAID', '2026-01-08'),
(2, '2026-02-18', 'PENDING', NULL),
(2, '2026-03-20', 'PAID', '2026-03-20'),
(3, '2026-01-12', 'PAID', '2026-01-12'),
(3, '2026-03-15', 'PAID', '2026-03-15'),
(4, '2026-02-05', 'PAID', '2026-02-05'),
(4, '2026-03-25', 'PENDING', NULL),
(5, '2026-04-05', 'PAID', '2026-04-05'),
(6, '2026-04-10', 'PENDING', NULL),
(7, '2026-04-20', 'PAID', '2026-04-20');

INSERT INTO order_items
(order_id, product_id, quantity, unit_price)
VALUES
(1, 1, 1, 55000),
(1, 3, 2, 2000),

(2, 2, 1, 25000),
(2, 6, 10, 100),

(3, 4, 1, 7500),
(3, 7, 2, 250),

(4, 5, 1, 12000),

(5, 1, 1, 55000),
(5, 8, 2, 1500),

(6, 2, 2, 25000),
(6, 3, 1, 2000),

(7, 4, 1, 7500),

(8, 1, 1, 55000),
(8, 6, 5, 100),

(9, 5, 1, 12000),
(9, 7, 4, 250),

(10, 3, 3, 2000),
(10, 8, 1, 1500),

(11, 2, 1, 25000),
(11, 4, 1, 7500),

(12, 1, 1, 55000),

(13, 5, 2, 12000),
(13, 6, 10, 100),

(14, 8, 2, 1500),

(15, 3, 2, 2000),
(15, 7, 5, 250);

SELECT
    p.product_id,
    p.product_name,
    SUM(oi.quantity * oi.unit_price) AS total_revenue
FROM products p
JOIN order_items oi
    ON p.product_id = oi.product_id
GROUP BY p.product_id, p.product_name
ORDER BY total_revenue DESC
LIMIT 5;

SELECT
    DATE_FORMAT(o.order_date, '%Y-%m') AS sales_month,
    ROUND(SUM(oi.quantity * oi.unit_price), 2) AS monthly_sales
FROM orders o
JOIN order_items oi
    ON o.order_id = oi.order_id
GROUP BY DATE_FORMAT(o.order_date, '%Y-%m')
ORDER BY sales_month;

-- customers with more than three orders (HAVING),
select c.customer_id,c.first_name,c.last_name ,count(o.order_id) as tot_orders
from customers c
join orders o on c.customer_id=o.customer_id
group by c.customer_id,c.first_name,c.last_name 
having count(o.order_id)>3;

select c.city,round(
sum(oi.quantity*oi.unit_price)/count(DISTINCT o.order_id))
as avg_basket_value
from customers c join orders o on 
c.customer_id=o.customer_id
join order_items oi on
o.order_id=oi.order_id
group by c.city;

select o.order_id,o.customer_id,o.order_date,o.payment_status
 from
orders o left join  customers c on
o.customer_id=c.customer_id where o.payment_date is null;

select c.customer_id,c.first_name,c.last_name
from customers c left join orders o
on c.customer_id=o.customer_id where o.order_id is null; 

SELECT
    p.category,
    SUM(oi.quantity * oi.unit_price) AS category_revenue
FROM products p
JOIN order_items oi
    ON p.product_id = oi.product_id
GROUP BY p.category
ORDER BY category_revenue DESC;

SELECT
    o.order_date,
    ROUND(SUM(oi.quantity * oi.unit_price), 2) AS daily_sales
FROM orders o
JOIN order_items oi
    ON o.order_id = oi.order_id
GROUP BY o.order_date
ORDER BY daily_sales DESC
LIMIT 1;

-- task2 --------------------------------------------------------

select customer_id,
upper(first_name) as first_name,
concat(first_name,' ',last_name) as customer_name,
city,email,
date_format(registration_date,"%d-%m-%Y") as formatted_date,
datediff(curdate(),registration_date) as days_since_reg,
round(customer_id*1000.50,2)as sample_account
from customers;

-- task 3---------------------------------------------------------------------------------------------------------------------------
select count(*),count(payment_date) as paid_orders,
sum(datediff(payment_date,order_date)) as total_payment_days, 
avg(datediff(payment_date,order_date)) as average_payment_days from orders;

----------------------- task 4-----------------------------------------------------------------------------
SELECT
    customer_id,
    order_date,
    payment_status
FROM orders
WHERE payment_status = 'PAID';


select c.customer_id,c.first_name,c.last_name,count(o.order_id)as tot_orders 
from customers c join orders o on c.customer_id=o.customer_id
group by c.customer_id,c.first_name,c.last_name
having count(o.order_id)>3;

