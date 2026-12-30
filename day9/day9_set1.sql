CREATE DATABASE order_management;
USE order_management;
CREATE TABLE customers (
    customerNumber INT PRIMARY KEY,
    customerName VARCHAR(50),
    city VARCHAR(50),
    phone VARCHAR(20)
);
CREATE TABLE products (
    productCode VARCHAR(15) PRIMARY KEY,
    productName VARCHAR(100),
    productVendor VARCHAR(50),
    buyPrice DECIMAL(10,2),
    MSRP DECIMAL(10,2),
    quantityInStock INT
);
CREATE TABLE orders (
    orderNumber INT AUTO_INCREMENT PRIMARY KEY,
    orderDate DATE,
    requiredDate DATE,
    status VARCHAR(30),
    customerNumber INT,
    FOREIGN KEY (customerNumber)
    REFERENCES customers(customerNumber)
);
CREATE TABLE orderdetails (
    orderNumber INT,
    productCode VARCHAR(15),
    quantityOrdered INT,
    priceEach DECIMAL(10,2),
    orderLineNumber INT,

    PRIMARY KEY (orderNumber, productCode),

    FOREIGN KEY (orderNumber)
    REFERENCES orders(orderNumber),

    FOREIGN KEY (productCode)
    REFERENCES products(productCode)
);
INSERT INTO customers VALUES
(101, 'Arun', 'Chennai', '9876543210'),
(102, 'Priya', 'Coimbatore', '9876543211'),
(103, 'Karthik', 'Madurai', '9876543212'),
(104, 'Divya', 'Salem', '9876543213');
INSERT INTO products VALUES
('P101', 'Laptop', 'Dell', 40000, 50000, 50),
('P102', 'Mouse', 'HP', 300, 500, 500),
('P103', 'Keyboard', 'Logitech', 700, 1000, 20),
('P104', 'Monitor', 'Samsung', 8000, 10000, 200),
('P105', 'Headphones', 'Sony', 1500, 2000, 5);
INSERT INTO orders
(orderDate, requiredDate, status, customerNumber)
VALUES
('2026-12-19', '2026-12-24', 'In Process', 101),
('2026-12-21', '2026-12-29', 'In Process', 102),
('2026-12-26', '2027-01-02', 'Shipped', 103),
('2026-12-25', '2027-01-01', 'In Process', 104);
INSERT INTO orderdetails VALUES
(1, 'P101', 2, 50000, 1),
(1, 'P102', 3, 500, 2),
(2, 'P103', 5, 1000, 1),
(3, 'P104', 2, 10000, 1),
(4, 'P105', 1, 2000, 1);

create view  vw_order_summary as
select  productCode,productName,
quantityInStock,MSRP
FROM products;
select * from vw_order_summary;

create view vw_low_stock as
select productcode,productname,quantityInstock
from products where quantityInstock<1000;
select * from vw_low_stock;

create view vw_stock_check as
select productcode,productname,quantityinstock
from products where quantityinstock<1000
with check option;


use hexawaredb;
select * from orders;
delimiter $$
create procedure sp_place(in p_custnum int,in p_prodcode varchar(15),
in p_quantity int,in p_price decimal(10,2),out p_ordnum int)
begin
declare v_stock int;
declare exit handler for sqlexception
begin
rollback;
resignal;
end;
start transaction;
if p_quantity <=0 or p_price<0 then
signal sqlstate '45000' 
set message_text='Invalid quantity or price';
end if;
select quantityInStock
into v_stock
from products
where productcode=p_prodcode
for update;
if v_stock is null then
signal sqlstate '45000'
set message_text='Product not found';
end if;
if v_stock<p_quantity then
signal sqlstate '45000'
set message_text='Insufficient stock';
end if;
insert into orders(orderdate,requireddate,status,customernumber)
values(curdate(),date_add(curdate(),interval 7 day),'In Process',p_custnum);
set p_ordnum=last_insert_id();
insert into orderdetails(
ordernumber,productcode,quantityordered,priceeach,orderlinenumber)
values(p_ordnum,p_prodcode,p_quantity,p_price,1);
update products set quantityinstock=quantityinstock-p_quantity
where productcode=p_prodcode;
commit;
end $$
delimiter ;

SET @ord_num = 0;
CALL sp_place(
    103,
    'P101',
    5,
    40000.00,
    @ord_num
);
SELECT @ord_num AS Generated_Order_Number;
SELECT * FROM products;
SELECT *
FROM orders
ORDER BY orderNumber DESC
LIMIT 1;
SELECT *
FROM orderdetails
WHERE orderNumber = @ord_num;

delimiter $$
create function fn_order_total_with_tax(
p_ordnum int)
returns decimal(10,2)
deterministic
reads sql data
begin
declare v_tot decimal(10,2);
select sum(quantityordered*priceeach)
into v_tot
from orderdetails where
ordernumber=p_ordnum;
return v_tot*1.18;
end $$
delimiter ;  

SELECT fn_order_total_with_tax(1)
AS Total_With_Tax;


-- task 4 ---------
INSERT INTO orders (
    orderDate,
    requiredDate,
    status,
    customerNumber
)
VALUES
(CURDATE() - INTERVAL 5 DAY, CURDATE(), 'PENDING', 101),
(CURDATE() - INTERVAL 6 DAY, CURDATE(), 'PENDING', 102),
(CURDATE(), CURDATE() + INTERVAL 7 DAY, 'PENDING', 103);
CREATE TABLE order_followups (
    followup_id INT AUTO_INCREMENT PRIMARY KEY,
    orderNumber INT,
    followup_date DATE,
    remarks VARCHAR(100)
);

drop procedure order_followup;

select * from orders;
delimiter $$
create procedure order_followup()
begin
declare v_ord int;
declare done int default 0;
declare cur cursor for
select
ordernumber from orders where status='PENDING' and
orderdate<date_sub(curdate(),interval 3 day);
declare continue handler for not found
set done=1;
open cur;
read_loop:loop
fetch cur into v_ord;
if done=1 then
leave read_loop;
end if;
insert order_followups( orderNumber,
            followup_date,
            remarks)
values(v_ord,curdate(), 'Pending order requires follow-up');
end loop;
close cur;
end $$
delimiter ;

call order_followup();
SELECT * FROM order_followups;

insert into order_followups(
ordernumber,followup_date,remarks)
select o.ordernumber,curdate(),
'Pending order requires follow-up'
from orders o 
where o.status='pending'
and o.orderdate<date_sub(curdate(),interval 3 day);


---- task 5 ------------------------

delimiter $$
create procedure check_quantity(in p_quantity int)
begin
if p_quantity<=0 then
signal sqlstate '45000'
set message_text='Quantity must be greater than zero';
end if;
select 'Order placed successfully' as message;
end $$
delimiter ;
CALL check_quantity(5);
CALL check_quantity(-2);