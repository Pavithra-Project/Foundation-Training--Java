CREATE DATABASE RetailReturnsDB;

USE RetailReturnsDB;
CREATE TABLE Customers (
    customer_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_name VARCHAR(100) NOT NULL,
    city VARCHAR(50),
    email VARCHAR(100) UNIQUE
);
CREATE TABLE Stores (
    store_id INT PRIMARY KEY AUTO_INCREMENT,
    store_name VARCHAR(100) NOT NULL,
    city VARCHAR(50),
    region VARCHAR(50) NOT NULL
);
CREATE TABLE Employees (
    employee_id INT PRIMARY KEY AUTO_INCREMENT,
    employee_name VARCHAR(100) NOT NULL,
    manager_id INT,
    store_id INT,
    FOREIGN KEY (manager_id) REFERENCES Employees(employee_id),
    FOREIGN KEY (store_id) REFERENCES Stores(store_id)
);
CREATE TABLE Products (
    product_id INT PRIMARY KEY AUTO_INCREMENT,
    product_name VARCHAR(100) NOT NULL,
    category VARCHAR(50),
    price DECIMAL(10,2) NOT NULL
);
CREATE TABLE Returns (
    return_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_id INT,
    product_id INT,
    store_id INT,
    employee_id INT,
    return_date DATE,
    quantity INT NOT NULL,
    return_reason VARCHAR(200),

    FOREIGN KEY (customer_id) REFERENCES Customers(customer_id),
    FOREIGN KEY (product_id) REFERENCES Products(product_id),
    FOREIGN KEY (store_id) REFERENCES Stores(store_id),
    FOREIGN KEY (employee_id) REFERENCES Employees(employee_id)
);
CREATE TABLE Refunds (
    refund_id INT PRIMARY KEY AUTO_INCREMENT,
    return_id INT,
    refund_amount DECIMAL(10,2) NOT NULL,
    refund_date DATE,

    FOREIGN KEY (return_id) REFERENCES Returns(return_id)
);
CREATE TABLE Sales (
    sale_id INT PRIMARY KEY AUTO_INCREMENT,
    product_id INT NOT NULL,
    store_id INT NOT NULL,
    quantity_sold INT NOT NULL,
    sale_date DATE,

    FOREIGN KEY (product_id) REFERENCES Products(product_id),
    FOREIGN KEY (store_id) REFERENCES Stores(store_id)
);
INSERT INTO Customers
(customer_id, customer_name, city, email)
VALUES
(1, 'Arun', 'Chennai', 'arun@gmail.com'),
(2, 'Priya', 'Madurai', 'priya@gmail.com'),
(3, 'Karthik', 'Coimbatore', 'karthik@gmail.com'),
(4, 'Divya', 'Salem', 'divya@gmail.com'),
(5, 'Rahul', 'Chennai', 'rahul@gmail.com'),
(6, 'Meena', 'Madurai', 'meena@gmail.com');
INSERT INTO Stores
(store_id, store_name, city, region)
VALUES
(1, 'Chennai Central', 'Chennai', 'South'),
(2, 'Madurai Mall', 'Madurai', 'South'),
(3, 'Coimbatore Plaza', 'Coimbatore', 'West'),
(4, 'Salem Market', 'Salem', 'West');
INSERT INTO Employees
(employee_id, employee_name, manager_id, store_id)
VALUES
(1, 'Ramesh', NULL, 1),
(2, 'Suresh', NULL, 2),
(3, 'Kumar', NULL, 3),
(4, 'Anitha', 1, 1),
(5, 'Bala', 1, 1),
(6, 'Sneha', 2, 2),
(7, 'Vijay', 3, 3),
(8, 'Priyanka', 3, 4);
INSERT INTO Products
(product_id, product_name, category, price)
VALUES
(1, 'Laptop', 'Electronics', 50000),
(2, 'Mobile', 'Electronics', 20000),
(3, 'Headphones', 'Accessories', 2000),
(4, 'Shoes', 'Fashion', 3000),
(5, 'Watch', 'Accessories', 5000),
(6, 'Keyboard', 'Electronics', 1500);
INSERT INTO Sales
(product_id, store_id, quantity_sold, sale_date)
VALUES
(1, 1, 100, '2026-12-01'),
(1, 2, 80, '2026-12-02'),
(2, 1, 100, '2026-12-03'),
(2, 2, 50, '2026-12-04'),
(3, 3, 100, '2026-12-05'),
(3, 4, 100, '2026-12-06'),
(4, 1, 100, '2026-12-07'),
(4, 2, 100, '2026-12-08'),
(5, 3, 100, '2026-12-09'),
(5, 4, 100, '2026-12-10'),
(6, 1, 100, '2026-12-11'),
(6, 3, 100, '2026-12-12');
INSERT INTO Returns
(return_id, customer_id, product_id, store_id,
 employee_id, return_date, quantity, return_reason)
VALUES
(1, 1, 1, 1, 4, '2026-12-13', 5, 'Damaged product'),
(2, 2, 2, 2, 6, '2026-12-13', 15, 'Wrong model'),
(3, 3, 3, 3, 7, '2026-12-14', 10, 'Poor quality'),
(4, 4, 4, 1, 5, '2026-12-14', 5, 'Size issue'),
(5, 5, 5, 4, 8, '2026-12-15', 20, 'Defective product'),
(6, 6, 6, 3, 7, '2026-12-15', 2, 'Missing keys'),
(7, 1, 2, 1, 4, '2026-12-16', 5, 'Battery issue'),
(8, 2, 3, 2, 6, '2026-12-16', 15, 'Sound issue'),
(9, 3, 4, 3, 7, '2026-12-17', 10, 'Wrong size'),
(10, 4, 1, 1, 5, '2026-12-17', 8, 'Screen issue'),
(11, 5, 5, 4, 8, '2026-12-18', 10, 'Not working'),
(12, 6, 6, 3, 7, '2026-12-18', 5, 'Damaged keys');
INSERT INTO Refunds
(refund_id, return_id, refund_amount, refund_date)
VALUES
(1, 1, 250000, '2026-12-14'),
(2, 2, 300000, '2026-12-14'),
(3, 4, 15000, '2026-12-15'),
(4, 5, 100000, '2026-12-16'),
(5, 6, 3000, '2026-12-16'),
(6, 7, 100000, '2026-12-17'),
(7, 8, 30000, '2026-12-17'),
(8, 10, 400000, '2026-12-18'),
(9, 11, 50000, '2026-12-19'),
(10, 12, 7500, '2026-12-19'),
(11, NULL, 500, '2026-12-20');


select p.product_name,
       sum(r.quantity) as returned_quantity,
       sum(s.quantity_sold) as sold_quantity,
       round(sum(r.quantity) * 100.0 / sum(s.quantity_sold), 2) as return_rate
from products p
join returns r on p.product_id = r.product_id
join sales s on p.product_id = s.product_id
group by p.product_id, p.product_name
having return_rate > 10;

select distinct c.customer_name
from customers c
join returns r on c.customer_id = r.customer_id
where not exists (
    select 1
    from refunds f
    where f.return_id = r.return_id
);

select s.store_name,
       sum(f.refund_amount) as total_refund
from stores s
join returns r on s.store_id = r.store_id
join refunds f on r.return_id = f.return_id
group by s.store_id, s.store_name
order by total_refund desc
limit 1;

select e.employee_name,
       m.employee_name as manager_name
from employees e
left join employees m
on e.manager_id = m.employee_id;

select s.store_name,
       sum(f.refund_amount) as total_refund
from stores s
join returns r on s.store_id = r.store_id
join refunds f on r.return_id = f.return_id
group by s.store_id, s.store_name;

select p.product_name,
       sum(r.quantity) as total_returned
from products p
join returns r on p.product_id = r.product_id
group by p.product_id, p.product_name
order by total_returned desc
limit 1;

select e.employee_name,
       count(r.return_id) as total_returns
from employees e
join returns r on e.employee_id = r.employee_id
group by e.employee_id, e.employee_name
having count(r.return_id) > 2;

select c.customer_name,
       sum(r.quantity) as total_returned
from customers c
join returns r on c.customer_id = r.customer_id
group by c.customer_id, c.customer_name
having sum(r.quantity) > (
    select avg(total_quantity)
    from (
        select sum(quantity) as total_quantity
        from returns
        group by customer_id
    ) as customer_totals
);

select c.customer_name,
       coalesce(sum(f.refund_amount), 0) as total_refund
from customers c
left join returns r on c.customer_id = r.customer_id
left join refunds f on r.return_id = f.return_id
group by c.customer_id, c.customer_name;

select refund_id,
       return_id,
       refund_amount
from refunds
where refund_amount > (
    select avg(refund_amount)
    from refunds
);

--- task 2 ---------------------------------------
select *
from returns
where return_id not in (
    select return_id
    from refunds
);
select *
from returns r
where not exists (
    select 1
    from refunds f
    where f.return_id = r.return_id
);
select *
from returns
where return_id not in (
    select return_id
    from refunds
    where return_id is not null
);


-- task 3--------------------------------------------------------------------------
select s.store_name, s.region, sum(f.refund_amount) as total_refund
from stores s
join returns r on s.store_id = r.store_id
join refunds f on r.return_id = f.return_id
group by s.store_id, s.store_name, s.region
having sum(f.refund_amount) > any (
    select sum(f2.refund_amount)
    from stores s2
    join returns r2 on s2.store_id = r2.store_id
    join refunds f2 on r2.return_id = f2.return_id
    where s2.region = s.region
    group by s2.store_id
);


select s.store_name, s.region, sum(f.refund_amount) as total_refund
from stores s
join returns r on s.store_id = r.store_id
join refunds f on r.return_id = f.return_id
group by s.store_id, s.store_name, s.region
having sum(f.refund_amount) > all (
    select sum(f2.refund_amount)
    from stores s2
    join returns r2 on s2.store_id = r2.store_id
    join refunds f2 on r2.return_id = f2.return_id
    where s2.region = s.region
      and s2.store_id <> s.store_id
    group by s2.store_id
);

--- task 4 ------------------------------------------------------
select c.customer_id, c.customer_name,
       sum(r.quantity) as total_returned
from customers c
join returns r on c.customer_id = r.customer_id
group by c.customer_id, c.customer_name
having sum(r.quantity) > (
    select avg(total_quantity)
    from (
        select sum(quantity) as total_quantity
        from returns
        group by customer_id
    ) as customer_totals
);


select s.store_id, s.store_name,
       sum(f.refund_amount) as total_refund
from stores s
join returns r on s.store_id = r.store_id
join refunds f on r.return_id = f.return_id
group by s.store_id, s.store_name
having sum(f.refund_amount) > (
    select avg(store_refund)
    from (
        select sum(f2.refund_amount) as store_refund
        from returns r2
        join refunds f2 on r2.return_id = f2.return_id
        group by r2.store_id
    ) as store_totals
);


