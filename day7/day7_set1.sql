CREATE DATABASE logistics_db;
USE logistics_db;
CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(50),
    city VARCHAR(50)
);
CREATE TABLE hubs (
    hub_id INT PRIMARY KEY,
    hub_name VARCHAR(50),
    city VARCHAR(50)
);
CREATE TABLE carriers (
    carrier_id INT PRIMARY KEY,
    carrier_name VARCHAR(50)
);
CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    employee_name VARCHAR(50),
    manager_id INT,
    FOREIGN KEY (manager_id)
    REFERENCES employees(employee_id)
);
CREATE TABLE shipments (
    shipment_id INT PRIMARY KEY,
    customer_id INT,
    carrier_id INT,
    source_hub INT,
    destination_hub INT,
    shipping_date DATE,
    delivery_date DATE,
    shipping_cost DECIMAL(10,2),

    FOREIGN KEY (customer_id)
    REFERENCES customers(customer_id),

    FOREIGN KEY (carrier_id)
    REFERENCES carriers(carrier_id),

    FOREIGN KEY (source_hub)
    REFERENCES hubs(hub_id),

    FOREIGN KEY (destination_hub)
    REFERENCES hubs(hub_id)
);
CREATE TABLE delivery_events (
    event_id INT PRIMARY KEY,
    shipment_id INT,
    event_date DATE,
    event_status VARCHAR(30),

    FOREIGN KEY (shipment_id)
    REFERENCES shipments(shipment_id)
);

INSERT INTO customers VALUES
(1, 'Arun', 'Chennai'),
(2, 'Priya', 'Madurai'),
(3, 'Karthik', 'Coimbatore'),
(4, 'Divya', 'Salem'),
(5, 'Rahul', 'Trichy');
INSERT INTO hubs VALUES
(101, 'Chennai Hub', 'Chennai'),
(102, 'Madurai Hub', 'Madurai'),
(103, 'Coimbatore Hub', 'Coimbatore'),
(104, 'Salem Hub', 'Salem'),
(105, 'Trichy Hub', 'Trichy');
INSERT INTO carriers VALUES
(1, 'BlueDart'),
(2, 'Delhivery'),
(3, 'DTDC'),
(4, 'FedEx');
INSERT INTO employees VALUES
(1, 'Ramesh', NULL),
(2, 'Suresh', 1),
(3, 'Kumar', 1),
(4, 'Priya', 2),
(5, 'Divya', 2);
INSERT INTO shipments VALUES
(1001, 1, 1, 101, 102, '2026-12-01', '2026-12-05', 500),
(1002, 2, 2, 102, 103, '2026-12-02', '2026-12-03', 300),
(1003, 3, 1, 103, 101, '2026-12-03', '2026-12-08', 700),
(1004, 1, 3, 101, 104, '2026-12-04', '2026-12-07', 450),
(1005, 4, 2, 104, 105, '2026-12-05', '2026-12-06', 250),
(1006, 5, 4, 102, 101, '2026-12-06', '2026-12-12', 800),
(1007, 2, 1, 103, 102, '2026-12-07', '2026-12-09', 350),
(1008, 3, 3, 101, 103, '2026-12-08', '2026-12-10', 600);
INSERT INTO delivery_events VALUES
(1, 1001, '2026-12-02', 'In Transit'),
(2, 1001, '2026-12-05', 'Delivered'),
(3, 1002, '2026-12-03', 'Delivered'),
(4, 1003, '2026-12-06', 'Delayed'),
(5, 1003, '2026-12-08', 'Delivered'),
(6, 1004, '2026-12-07', 'Delivered'),
(7, 1005, '2026-12-06', 'Delivered'),
(8, 1006, '2026-12-10', 'Delayed'),
(9, 1006, '2026-12-12', 'Delivered'),
(10, 1007, '2026-12-09', 'Delivered');

SELECT * FROM customers;
SELECT * FROM hubs;
SELECT * FROM carriers;
SELECT * FROM employees;
SELECT * FROM shipments;
SELECT * FROM delivery_events;


SELECT s.shipment_id, c.carrier_name,
       s.shipping_date, s.delivery_date,
       DATEDIFF(s.delivery_date, s.shipping_date) AS delivery_days
FROM shipments s
INNER JOIN carriers c
ON s.carrier_id = c.carrier_id
WHERE DATEDIFF(s.delivery_date, s.shipping_date) > 2;

SELECT c.customer_name, s.shipment_id, s.shipping_cost
FROM customers c
INNER JOIN shipments s
ON c.customer_id = s.customer_id;

SELECT c.customer_name, s.shipment_id
FROM customers c
LEFT JOIN shipments s
ON c.customer_id = s.customer_id;

SELECT h.hub_id, h.hub_name
FROM shipments s
RIGHT JOIN hubs h
ON s.source_hub = h.hub_id
WHERE s.shipment_id IS NULL;

SELECT s.shipment_id,
       h1.hub_name AS source_hub,
       h2.hub_name AS destination_hub
FROM shipments s
INNER JOIN hubs h1
ON s.source_hub = h1.hub_id
INNER JOIN hubs h2
ON s.destination_hub = h2.hub_id;

SELECT e.employee_name AS employee,
       m.employee_name AS supervisor
FROM employees e
LEFT JOIN employees m
ON e.manager_id = m.employee_id;

SELECT c.carrier_name, s.shipment_id
FROM carriers c
LEFT JOIN shipments s
ON c.carrier_id = s.carrier_id;

SELECT h.hub_name, s.shipment_id
FROM hubs h
LEFT JOIN shipments s
ON h.hub_id = s.destination_hub;
SELECT s.shipment_id,
       d.event_date,
       d.event_status
FROM shipments s
INNER JOIN delivery_events d
ON s.shipment_id = d.shipment_id;

SELECT c.customer_name,
       s.shipment_id,
       cr.carrier_name
FROM customers c
LEFT JOIN shipments s
ON c.customer_id = s.customer_id
LEFT JOIN carriers cr
ON s.carrier_id = cr.carrier_id;


-- task2 -------------------------------------------------------------------------------------------

SELECT customer_name
FROM customers
WHERE customer_id IN (
    SELECT customer_id
    FROM shipments
    GROUP BY customer_id
    HAVING COUNT(DISTINCT destination_hub) = 
    (SELECT COUNT(*) FROM hubs)
);


SELECT customer_name
FROM customers c
WHERE EXISTS (
    SELECT 1
    FROM shipments s
    WHERE s.customer_id = c.customer_id
);

SELECT carrier_name
FROM carriers c
JOIN shipments s ON c.carrier_id = s.carrier_id
GROUP BY c.carrier_id, c.carrier_name
HAVING AVG(DATEDIFF(s.delivery_date, s.shipping_date)) > ALL (
    SELECT AVG(DATEDIFF(delivery_date, shipping_date))
    FROM shipments
    GROUP BY carrier_id
);

----- task 3 ----------------------------------------------------------------------------

SELECT customer_name
FROM customers c
WHERE EXISTS (
    SELECT 1
    FROM shipments s
    WHERE s.customer_id = c.customer_id
);

SELECT DISTINCT c.customer_name
FROM customers c
INNER JOIN shipments s
ON c.customer_id = s.customer_id;


SELECT *
FROM shipments
WHERE carrier_id IN (
    SELECT carrier_id
    FROM carriers
    WHERE carrier_name = 'BlueDart'
);
SELECT s.*
FROM shipments s
INNER JOIN carriers c
ON s.carrier_id = c.carrier_id
WHERE c.carrier_name = 'BlueDart';

-- task 4 --------------------------------------------------------------------------------------------------
SELECT h.hub_name, MAX(s.shipping_cost) AS second_highest_cost
FROM shipments s
JOIN hubs h ON s.source_hub = h.hub_id
WHERE s.shipping_cost < (
    SELECT MAX(s2.shipping_cost)
    FROM shipments s2
    WHERE s2.source_hub = s.source_hub
)
GROUP BY h.hub_id, h.hub_name;