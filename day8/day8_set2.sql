CREATE DATABASE AirlineDB;
USE AirlineDB;

CREATE TABLE Seats (
    seat_id INT PRIMARY KEY,
    flight_id INT,
    seat_no VARCHAR(10),
    status VARCHAR(20)
) ENGINE=InnoDB;

CREATE TABLE Bookings (
    booking_id INT PRIMARY KEY,
    passenger_name VARCHAR(50),
    flight_id INT,
    seat_id INT,
    fare DECIMAL(10,2),
    FOREIGN KEY (seat_id) REFERENCES Seats(seat_id)
) ENGINE=InnoDB;


INSERT INTO Seats VALUES
(1, 101, 'A1', 'AVAILABLE'),
(2, 101, 'A2', 'AVAILABLE'),
(3, 102, 'B1', 'AVAILABLE');

INSERT INTO Bookings VALUES
(1, 'Arun', 101, 2, 5000),
(2, 'Priya', 101, 1, 5000),
(3, 'Karthik', 102, 3, 7000);

INSERT INTO Seats VALUES
(4, 101, 'A3', 'AVAILABLE');

start transaction;

select status from seats 
where seat_id=4
for update;

insert into bookings (booking_id,passenger_name,
flight_id,seat_id,fare) values
(4,'Divya',101,4,6000);

update seats set status='BOOKED'
where seat_id=4;
commit;


------------ task 2---------------------------------

DELETE FROM Bookings
WHERE seat_id = 4;

UPDATE Seats
SET status = 'AVAILABLE'
WHERE seat_id = 4;

SELECT * FROM Seats
WHERE seat_id = 4;


START TRANSACTION;

SELECT status
FROM Seats
WHERE seat_id = 4
FOR UPDATE;

grant all privileges on AirLineDb.* to 'USER1'@'localhost';

INSERT INTO Bookings
(booking_id, passenger_name, flight_id, seat_id, fare)
VALUES
(9, 'Divya', 101, 4, 3000);
---- task 3 ----------
select passenger_name,flight_id,fare ,
rank() over(
partition by flight_id order by fare desc) as fare_rank,
dense_rank() over(partition by flight_id order by fare desc)
as dense_fare 
from  bookings;

---- task 4 ---------------------

with passenger_report as(
select passenger_name,flight_id,fare,
rank()over(partition by flight_id order by fare desc)
as fare_rank,
dense_rank()over(partition by flight_id order by fare desc)
as dense_fare_rank 
from bookings)
select 
passenger_name,flight_id,fare,fare_rank,dense_fare_rank,
sum(fare) over(partition by flight_id order by fare desc,
passenger_name rows between unbounded preceding and current row)
as running_revenue
from passenger_report;
 
--- task 5 ---------------------------
select passenger_name,flight_id,fare
from bookings b
where fare >
(select avg(fare)from bookings where flight_id=b.flight_id);

