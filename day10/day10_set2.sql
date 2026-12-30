CREATE DATABASE BankAuditDB;
USE BankAuditDB;
CREATE TABLE accounts (
    account_id INT PRIMARY KEY,
    customer_name VARCHAR(100),
    account_type VARCHAR(20),
    balance DECIMAL(12,2),
    last_txn_date DATE
);
INSERT INTO accounts
(account_id, customer_name, account_type, balance, last_txn_date)
VALUES
(101, 'Arun', 'Savings', 25000.00, NULL),
(102, 'Priya', 'Savings', 40000.00, NULL),
(103, 'Kumar', 'Current', 15000.00, NULL),
(104, 'Divya', 'Savings', 10000.00, NULL),
(105, 'Rahul', 'Current', 30000.00, NULL);
CREATE TABLE account_transaction (
    txn_id INT PRIMARY KEY AUTO_INCREMENT,
    account_id INT,
    txn_type VARCHAR(20),
    amount DECIMAL(12,2),
    txn_date DATE,
    FOREIGN KEY (account_id)
        REFERENCES accounts(account_id)
);
INSERT INTO account_transaction
(account_id, txn_type, amount, txn_date)
VALUES
(101, 'Deposit', 5000.00, '2026-12-20'),
(102, 'Withdrawal', 2000.00, '2026-12-21'),
(103, 'Deposit', 3000.00, '2026-12-22'),
(104, 'Withdrawal', 1000.00, '2026-12-23'),
(105, 'Deposit', 7000.00, '2026-12-24');
CREATE TABLE transaction_audit (
    audit_id INT PRIMARY KEY AUTO_INCREMENT,
    txn_id INT,
    account_id INT,
    action_type VARCHAR(20),
    old_amount DECIMAL(12,2),
    new_amount DECIMAL(12,2),
    changed_by VARCHAR(100),
    changed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

delimiter $$
create trigger trg_account 
after insert on account_transaction
for each row
begin
insert into transaction_audit(
txn_id,account_id,action_type,old_amount,new_amount,
changed_by,changed_at)
values(new.txn_id,new.account_id,'INSERT',
null,new.amount,
current_user(),now());
end $$
delimiter ;
delimiter $$
create trigger trg_acc_update 
after update on account_transaction
for each row
begin
insert into transaction_audit(txn_id,account_id,action_type,old_amount,new_amount,
changed_by,changed_at)
values(new.txn_id,new.account_id,'UPDATE',
old.amount,new.amount,
current_user(),now());
end $$
delimiter ;

delimiter $$
create trigger trg_acc_del
after delete on account_transaction
for each row
begin
insert into transaction_audit(txn_id,account_id,action_type,old_amount,new_amount,
changed_by,changed_at)values
(old.txn_id,old.account_id,'DELETE',
old.amount,null,
current_user(),now());
end $$
delimiter ;

insert into account_transaction(account_id,txn_type,amount,
txn_date) values (101,'Deposit',3000,curdate());
UPDATE account_transaction
SET amount = 5000
WHERE txn_id = 1;
DELETE FROM account_transaction
WHERE txn_id = 2;
SELECT * FROM transaction_audit;

---- task 2 --------------------------------------------------------------------------------------

delimiter $$
create trigger trg_saving
before update on accounts 
for each row 
begin
if new.account_type='Savings' 
and new.balance<0 then
signal sqlstate '45000'
set message_text='Savings account balance cannot be negative';
end if;
end $$
delimiter ;
UPDATE accounts
SET balance = 20000
WHERE account_id = 101;
UPDATE accounts
SET balance = -500
WHERE account_id = 101;
SELECT account_id, customer_name, account_type, balance
FROM accounts
WHERE account_id = 101;


-------------- task 3 -------------------------------------
START TRANSACTION;
UPDATE accounts
SET balance = CASE
    WHEN account_id = 101 THEN 30000
    WHEN account_id = 102 THEN 45000
    WHEN account_id = 103 THEN 20000
    WHEN account_id = 104 THEN -500
    WHEN account_id = 105 THEN 35000
END
WHERE account_id IN (101, 102, 103, 104, 105);
ROLLBACK;
SELECT account_id, customer_name, balance
FROM accounts;

------ task 5 --------------------------------------------

delimiter $$
create trigger trg_last_txn_date
after insert on account_transaction
for each row
begin
update accounts set last_txn_date = (
select max(txn_date) from account_transaction
where account_id=new.account_id)
where account_id=new.account_id;
end $$
delimiter ;
INSERT INTO account_transaction
(account_id, txn_type, amount, txn_date)
VALUES
(101, 'Deposit', 5000, '2026-12-28');
SELECT account_id, customer_name, last_txn_date
FROM accounts;