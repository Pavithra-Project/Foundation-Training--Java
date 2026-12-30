CREATE DATABASE telecom_db;

USE telecom_db;
CREATE TABLE subscribers (
    subscriber_id INT PRIMARY KEY,
    subscriber_name VARCHAR(50),
    phone_number VARCHAR(15),
    email VARCHAR(100),
    subscriber_type VARCHAR(20),
    balance DECIMAL(10,2),
    plan_id INT,
    activation_date DATE,
    validity_date DATE
);
CREATE TABLE plans (
    plan_id INT PRIMARY KEY,
    plan_name VARCHAR(50),
    recharge_amount DECIMAL(10,2),
    validity_days INT,
    plan_type VARCHAR(20),
    status VARCHAR(20)
);
CREATE TABLE recharge_history (
    recharge_id INT PRIMARY KEY AUTO_INCREMENT,
    subscriber_id INT,
    plan_id INT,
    recharge_amount DECIMAL(10,2),
    recharge_date DATETIME DEFAULT CURRENT_TIMESTAMP,
    balance_after DECIMAL(10,2),

    FOREIGN KEY (subscriber_id)
    REFERENCES subscribers(subscriber_id),

    FOREIGN KEY (plan_id)
    REFERENCES plans(plan_id)
);
CREATE TABLE notifications (
    notification_id INT PRIMARY KEY AUTO_INCREMENT,
    subscriber_id INT,
    message VARCHAR(255),
    notification_date DATETIME DEFAULT CURRENT_TIMESTAMP,
    status VARCHAR(20) DEFAULT 'PENDING',

    FOREIGN KEY (subscriber_id)
    REFERENCES subscribers(subscriber_id)
);

INSERT INTO plans VALUES
(1, 'Basic Plan', 99, 28, 'PREPAID', 'ACTIVE'),
(2, 'Smart Plan', 199, 56, 'PREPAID', 'ACTIVE'),
(3, 'Premium Plan', 299, 84, 'PREPAID', 'ACTIVE'),
(4, 'Unlimited Plan', 499, 90, 'PREPAID', 'ACTIVE');

INSERT INTO subscribers VALUES
(101, 'Arun', '9876543210', 'arun@gmail.com',
 'PREPAID', 25, 1, '2026-01-01', '2027-01-15'),

(102, 'Priya', '9876543211', 'priya@gmail.com',
 'PREPAID', 40, 2, '2026-02-01', '2027-02-15'),

(103, 'Karthik', '9876543212', 'karthik@gmail.com',
 'PREPAID', 75, 3, '2026-03-01', '2027-01-05'),

(104, 'Divya', '9876543213', 'divya@gmail.com',
 'PREPAID', 10, 1, '2026-04-01', '2026-12-30'),

(105, 'Rahul', '9876543214', 'rahul@gmail.com',
 'POSTPAID', 20, NULL, '2026-05-01', '2027-05-01'),

(106, 'Sneha', '9876543215', 'sneha@gmail.com',
 'PREPAID', 150, 4, '2026-06-01', '2027-03-15'),

(107, 'Vijay', '9876543216', 'vijay@gmail.com',
 'PREPAID', 45, 2, '2026-07-01', '2027-01-10'),

(108, 'Meena', '9876543217', 'meena@gmail.com',
 'POSTPAID', 100, NULL, '2026-08-01', '2027-08-01');
 
 INSERT INTO recharge_history
(subscriber_id, plan_id, recharge_amount, balance_after)
VALUES
(101, 1, 99, 124),
(102, 2, 199, 239),
(103, 3, 299, 374),
(104, 1, 99, 109),
(106, 4, 499, 649),
(107, 2, 199, 244);

create view vw_prepaid_subscribers as
select   subscriber_id,subscriber_name,subscriber_type,
balance,plan_id,activation_date,
validity_date from subscribers where subscriber_type='prepaid';

select * from vw_prepaid_subscribers;

CREATE VIEW vw_recharge_summary AS
SELECT
    rh.recharge_id,
    s.subscriber_name,
    p.plan_name,
    rh.recharge_amount,
    rh.recharge_date,
    rh.balance_after
FROM recharge_history rh
JOIN subscribers s
    ON rh.subscriber_id = s.subscriber_id
JOIN plans p
    ON rh.plan_id = p.plan_id;
select * from vw_recharge_summary;

----- task 2--------------------------------------------------

drop procedure sp_recharge;
delimiter $$
create procedure sp_recharge(in ssid int, 
in splan_id int,
out new_bal decimal(10,2))
begin
declare v_amt int;
declare v_cnt int;
declare v_bal decimal;
declare exit handler for sqlexception
begin
rollback;
resignal;
end;
select count(*) into v_cnt from subscribers 
where subscriber_id=ssid and subscriber_type='prepaid';
if v_cnt = 0 then
signal sqlstate '45000'
set message_text = 'invalid';
end if;
select count(*) into v_cnt from plans
where plan_id=splan_id and status='active';
if v_cnt=0 then
signal sqlstate '45000'
set message_text='invalid';
end if;
select recharge_amount into v_amt from plans where
plan_id=splan_id;
if v_amt<=0   then
signal sqlstate '45000'
set message_text='invalid';
end if;
start transaction;
update subscribers set balance =balance+ v_amt,
plan_id=splan_id where subscriber_id=ssid;
select balance into v_bal from subscribers
where subscriber_id=ssid;
insert into recharge_history(
subscriber_id,plan_id,recharge_amount,balance_after)
values(ssid,splan_id,v_amt,v_bal);
set new_bal=v_bal;
commit;
end $$
delimiter ;

call sp_recharge(101, 2, @new_balance);
SELECT * FROM subscribers
WHERE subscriber_id = 101;

-------- task 3-----------------------------------------------
drop function fn_validity_days_left;
delimiter $$
create function fn_validity_days_left(ssid int)
returns int
deterministic
reads sql data
begin
declare v_days int;
select datediff(validity_date,activation_date)into v_days
from subscribers where subscriber_id=ssid;
return v_days;
end $$
delimiter ;

SELECT
    subscriber_id,
    subscriber_name,
    validity_date,
    fn_validity_days_left(subscriber_id) AS days_left
FROM subscribers;

------------------------ Task 4 --------------------------------------------------
delimiter $$
create procedure pr_subscribers()
begin
declare v_id int;
declare v_bal decimal(10,2);
declare done int default 0;
declare cur cursor for
select subscriber_id,balance from subscribers
where balance<50;
declare continue handler for not found
set done=1;
open cur;
read_loop:loop
fetch cur into v_id,v_bal;
if done =1 then
leave read_loop;
end if;
insert into notifications(subscriber_id,message)
values(v_id,concat("low balance alert.Current balance: ",v_bal));
end loop;
close cur;
end $$
delimiter ;

CALL pr_subscribers();

SELECT * FROM notifications;

insert into notifications(subscriber_id,message)
select subscriber_id,
concat('Low balance alert. Current balance: ', balance)
from subscribers where balance < 50;

SELECT * FROM notifications;


-------- task 5 -------------------
delimiter $$
create procedure sp_validate_recharge(in p_amt decimal(10,2))
begin
declare exit handler for sqlexception
begin
select 'error';
end;
if p_amt<=0 then
signal sqlstate '45000'
set message_text='invalid';
end if;
select 'valid';
end $$
delimiter ;
CALL sp_validate_recharge(199);
