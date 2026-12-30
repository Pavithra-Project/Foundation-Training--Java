CREATE DATABASE insurance_db;
USE insurance_db;

CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(100),
    email VARCHAR(100),
    phone VARCHAR(15),
    address VARCHAR(200)
);

CREATE TABLE policies (
    policy_id INT PRIMARY KEY,
    customer_id INT,
    policy_type VARCHAR(50),
    start_date DATE,
    due_date DATE,
    premium DECIMAL(10,2),
    status VARCHAR(20),
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);



CREATE TABLE claims (
    claim_id INT PRIMARY KEY AUTO_INCREMENT,
    policy_id INT,
    claim_status VARCHAR(20),
    FOREIGN KEY (policy_id) REFERENCES policies(policy_id)
);

CREATE TABLE policy_audit (
    audit_id INT PRIMARY KEY AUTO_INCREMENT,
    policy_id INT,
    action VARCHAR(50),
    old_premium DECIMAL(10,2),
    new_premium DECIMAL(10,2),
    action_date DATETIME
);

CREATE TABLE lapse_log (
    log_id INT PRIMARY KEY AUTO_INCREMENT,
    policy_id INT,
    old_status VARCHAR(20),
    new_status VARCHAR(20),
    log_date DATETIME
);

INSERT INTO customers VALUES
(1, 'Arun', 'arun@gmail.com', '9876543210', 'Coimbatore'),
(2, 'Priya', 'priya@gmail.com', '9876543211', 'Madurai'),
(3, 'Kumar', 'kumar@gmail.com', '9876543212', 'Chennai');

INSERT INTO policies VALUES
(101, 1, 'Health', CURDATE(), CURDATE() + INTERVAL 30 DAY, 10000, 'ACTIVE'),
(102, 2, 'Life', CURDATE(), CURDATE() + INTERVAL 30 DAY, 15000, 'ACTIVE'),
(103, 3, 'Vehicle', CURDATE() - INTERVAL 60 DAY, CURDATE() - INTERVAL 10 DAY, 8000, 'ACTIVE');

INSERT INTO claims(policy_id, claim_status) VALUES
(102, 'PENDING'),
(103, 'APPROVED');

create view vw_policy_due as
select 
p.policy_id,
p.policy_type,
p.due_date,
p.premium,
c.customer_id,c.customer_name,
c.email
from policies p
join customers c on p.customer_id=c.customer_id
where p.due_date between curdate() and date_add(curdate(),
interval 30 day);

SELECT * FROM vw_policy_due;


drop procedure sp_renew_policy;



DELIMITER $$

CREATE PROCEDURE sp_renew_policy(
    IN p_policy INT
)
BEGIN
    DECLARE v_status VARCHAR(20);
    DECLARE v_oldpre DECIMAL(10,2);
    DECLARE v_newpre DECIMAL(10,2);
    DECLARE v_polcnt INT DEFAULT 0;
    DECLARE v_pending_cnt INT DEFAULT 0;

    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        RESIGNAL;
    END;

    START TRANSACTION;

    -- Check active policy
    SELECT COUNT(*) INTO v_polcnt
    FROM policies
    WHERE policy_id = p_policy
      AND status = 'ACTIVE';

    IF v_polcnt = 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Policy not found or not active';
    END IF;

    -- Get old premium
    SELECT status, premium
    INTO v_status, v_oldpre
    FROM policies
    WHERE policy_id = p_policy
    FOR UPDATE;

    -- Check pending claims
    SELECT COUNT(*) INTO v_pending_cnt
    FROM claims
    WHERE policy_id = p_policy
      AND claim_status = 'PENDING';

    IF v_pending_cnt > 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Cannot renew policy: pending claim exists';
    END IF;

    -- Calculate new premium
    SET v_newpre = v_oldpre * 1.05;

    -- Update policy
    UPDATE policies
    SET premium = v_newpre,
        due_date = DATE_ADD(due_date, INTERVAL 1 YEAR)
    WHERE policy_id = p_policy;

    -- Insert audit record
    INSERT INTO policy_audit(
        policy_id,
        action,
        old_premium,
        new_premium,
        action_date
    )
    VALUES(
        p_policy,
        'POLICY RENEWED',
        v_oldpre,
        v_newpre,
        NOW()
    );

    COMMIT;

END $$

DELIMITER ;

CALL sp_renew_policy(101);

SELECT * FROM policies WHERE policy_id = 101;


---- task 3 ------------ ----------------------------

drop function fn_premium_with_no_claim_discount;
delimiter $$
create function fn_premium_with_no_claim_discount(
p_polid int)
returns decimal(10,2)
deterministic
reads sql data
begin
declare v_pre decimal(10,2);
declare v_claimcnt int  default 0;
select premium into v_pre
from policies where policy_id=p_polid;
SELECT COUNT(*) INTO v_claimcnt
    FROM claims
    WHERE policy_id = p_polid;
if v_claimcnt = 0 then
return v_pre*0.90;
else
return v_pre;
end if;
end $$
delimiter ;

SELECT
    p.policy_id,
    c.customer_name,
    p.premium AS original_premium,
    fn_premium_with_no_claim_discount(p.policy_id)
        AS discounted_premium
FROM policies p
JOIN customers c
    ON p.customer_id = c.customer_id;


---- task 4--------------------

drop procedure sp_lapse_policies;
delimiter $$
create procedure sp_lapse_policies(inout p int)
begin
declare done int default 0;
declare v_pol int ;
declare v_oldstatus varchar(20);
declare cur cursor for
select policy_id,status from policies
where due_date<curdate() and status ='active';
declare continue handler for not found 
set done=1;
open cur;
read_loop:loop
fetch cur into v_pol,v_oldstatus;
if done=1 then
leave read_loop;
end if;
update policies set status='LAPSED'
where policy_id=v_pol;
insert into lapse_log(
 policy_id,
            old_status,
            new_status,
            log_date)
values(v_pol,v_oldstatus,'LAPSED',NOW());
set p=p+1;
end loop;
close cur;
end $$
delimiter ;

SET @count = 0;

CALL sp_lapse_policies(@count);

SELECT @count AS processed_policies;

SELECT * FROM policies;

SELECT * FROM lapse_log;



INSERT INTO lapse_log(
    policy_id,
    old_status,
    new_status,
    log_date
)
SELECT
    policy_id,
    status,
    'LAPSED',
    NOW()
FROM policies
WHERE due_date < CURDATE()
  AND status = 'ACTIVE';


UPDATE policies
SET status = 'LAPSED'
WHERE due_date < CURDATE()
  AND status = 'ACTIVE';

-- task 5 -----------------------------------------------------------
UPDATE policies
SET due_date = CURDATE() - INTERVAL 5 DAY
WHERE policy_id = 102;
drop procedure lapse_pol;
delimiter $$
create procedure lapse_pol(inout p int)
begin
DECLARE v_count INT DEFAULT 0;
declare exit handler for sqlexception
begin
rollback;
resignal;
end;
start transaction;
insert into lapse_log(policy_id,old_status,new_status,log_date)
select 
policy_id,status,'lapsed',now() from policies
where due_date<curdate()
and status='active';
UPDATE policies
    SET status = 'LAPSED'
    WHERE due_date < CURDATE()
      AND status = 'ACTIVE';
set v_count=row_count();
set p=p+v_count;
commit;
end $$
delimiter ;
set sql_safe_updates=0;
set @count=0;
call lapse_pol(@count);
select @count as processed_policies;

SELECT
    policy_id,
    due_date,
    status
FROM policies;