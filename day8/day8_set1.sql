create database bankdb;
use bankdb;

create table bank_account(
account_id int primary key,
account_holder varchar(50),
balance decimal(10,2),
status varchar(20));
create table bank_transaction(
transaction_id int auto_increment primary key,
from_account int,
account decimal(10,2),
transaction_date datetime default current_timestamp,
transaction_type varchar(30));

INSERT INTO bank_account VALUES
(101, 'Arun', 10000.00, 'ACTIVE'),
(102, 'Priya', 5000.00, 'ACTIVE'),
(103, 'Kumar', 3000.00, 'INACTIVE');

SELECT * FROM bank_account;

start transaction;

select * from bank_account where
account_id in(101,103);

update bank_account set
balance =balance -2000
where account_id=101
and status = 'ACTIVE';

UPDATE Bank_Account
SET balance = balance + 2000
WHERE account_id = 102
AND status = 'ACTIVE';
rollback;
COMMIT;

-- task 2----------------
START TRANSACTION;

UPDATE Bank_Account
SET balance = balance - 2000
WHERE account_id = 101;

UPDATE Wrong_Table
SET balance = 1000;

ROLLBACK;


-- task 3--------------------
start transaction;
update bank_account set
balance = balance-2000
where account_id=101;

update bank_account set
balance = balance+2000
where account_id=102;

savepoint s1;

update bank_account set
balance = balance-50
where account_id=101;

rollback to savepoint s1;
commit;
select * from bank_account;

--- task4 --------------------------------------------
drop table transactions;
CREATE TABLE Transactions (
    id INT PRIMARY KEY,
    account_id INT,
    amount DECIMAL(10,2),
    type VARCHAR(10),
    transaction_date DATE
);
INSERT INTO Transactions VALUES
(1, 101, 10000, 'CREDIT', '2026-12-01'),
(2, 101, 2000, 'DEBIT', '2026-12-05'),
(3, 101, 1000, 'DEBIT', '2026-12-10'),
(4, 101, 3000, 'CREDIT', '2026-12-15');


with statement as(
select *,sum(
case
when type = 'credit' then amount
else -amount
end)
over(order by transaction_date,id)as balance
from transactions
where account_id=101)
select id,transaction_date,amount,type,
row_number() over(order by transaction_date,id) as row_num,
lag(balance,1,0) over(order by transaction_date,id)as previous_balance,
balance as current_balance
from statement;

--- task 5 ---------------------------------------------

SET autocommit = 1;

UPDATE Bank_Account
SET balance = balance - 500
WHERE account_id = 101;

SELECT * FROM Bank_Account;

SET autocommit = 0;

START TRANSACTION;

UPDATE Bank_Account
SET balance = balance - 500
WHERE account_id = 101;

ROLLBACK;

SELECT * FROM Bank_Account;



GRANT ALL PRIVILEGES ON bankdb.* TO 'USER1'@'localhost';
SHOW GRANTS FOR 'USER1'@'localhost';


SET SESSION TRANSACTION ISOLATION LEVEL READ COMMITTED;

START TRANSACTION;

SELECT balance
FROM Bank_Account
WHERE account_id = 101;

SELECT balance
FROM Bank_Account
WHERE account_id = 101;
