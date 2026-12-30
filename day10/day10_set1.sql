CREATE DATABASE RetailPriceDB;
USE RetailPriceDB;
CREATE TABLE product_price (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100),
    cost_price DECIMAL(10,2),
    selling_price DECIMAL(10,2)
);
INSERT INTO product_price
(product_id, product_name, cost_price, selling_price)
VALUES
(101, 'Laptop', 35000.00, 42000.00),
(102, 'Mobile', 12000.00, 15000.00),
(103, 'Keyboard', 500.00, 800.00),
(104, 'Mouse', 300.00, 500.00),
(105, 'Monitor', 8000.00, 10000.00);
CREATE TABLE price_audit (
    audit_id INT AUTO_INCREMENT PRIMARY KEY,
    product_id INT,
    old_price DECIMAL(10,2),
    new_price DECIMAL(10,2),
    changed_by VARCHAR(100),
    changed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

delimiter $$
create trigger after_update_price
after update on product_price 
for each row 
begin
insert into price_audit(product_id,old_price,new_price,
changed_by,changed_at) values
(old.product_id,old.selling_price,new.selling_price,
current_user(),now());
end $$
delimiter ;

---------------- task 2-------------------------------
delimiter $$
create trigger bf_update_price
before update on product_price
for each row
begin
if new.selling_price<new.cost_price then
signal sqlstate '45000'
set message_text='Selling price cannot be below cost price';
end if;
end $$
delimiter ;
UPDATE product_price
SET selling_price = 40000
WHERE product_id = 101;
UPDATE product_price
SET selling_price = 30000
WHERE product_id = 101;


---------------- task 3-----------------------------------------------------------------------------------

UPDATE product_price
SET selling_price = selling_price + 100
WHERE product_id = 101;

SELECT * FROM price_audit;

-- mul row update ---
UPDATE product_price
SET selling_price = selling_price + 100
WHERE product_id IN (101, 102, 103);
SELECT * FROM price_audit;

SELECT product_id, COUNT(*) AS total_changes
FROM price_audit
GROUP BY product_id;

----- Task 5 -------


SELECT
    TRIGGER_NAME,
    EVENT_MANIPULATION,
    EVENT_OBJECT_TABLE,
    ACTION_TIMING,
    ACTION_STATEMENT
FROM information_schema.TRIGGERS
WHERE TRIGGER_SCHEMA = 'RetailPriceDB';
