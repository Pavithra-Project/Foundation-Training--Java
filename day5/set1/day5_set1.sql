CREATE DATABASE InventoryDB;
USE InventoryDB;

CREATE TABLE Supplier (
    Supplier_ID VARCHAR(10) PRIMARY KEY,
    Supplier_Name VARCHAR(100) NOT NULL UNIQUE,
    Supplier_Phone VARCHAR(15) NOT NULL UNIQUE
) ENGINE=InnoDB;

CREATE TABLE Category (
    Category_ID VARCHAR(10) PRIMARY KEY,
    Category_Name VARCHAR(50) NOT NULL UNIQUE
) ENGINE=InnoDB;

CREATE TABLE Warehouse (
    Warehouse_ID VARCHAR(10) PRIMARY KEY,
    Warehouse_Name VARCHAR(100) NOT NULL UNIQUE
) ENGINE=InnoDB;

CREATE TABLE Product(
     SKU varchar(10) PRIMARY KEY,
     Product_name varchar(100)not null,
     Category_Id varchar(10) not null,
     Supplier_Id varchar(10) not null,
     Reorder_Level int not null default 0,
     constraint fk_product_category
     foreign key(Category_Id) references
     Category(Category_Id) on delete restrict
     on update cascade,
     
     constraint fk_product_supplier
     foreign key(Supplier_Id) references 
     Supplier(Supplier_Id) on delete restrict
     on update cascade,
     
     constraint ck_reorder_level
     check(Reorder_Level>=0)
     )Engine=InnoDB;

CREATE TABLE Inventory (
    SKU VARCHAR(10) NOT NULL,
    Warehouse_ID VARCHAR(10) NOT NULL,
    Quantity INT NOT NULL DEFAULT 0,

    PRIMARY KEY (SKU, Warehouse_ID),

    CONSTRAINT fk_inventory_product
        FOREIGN KEY (SKU)
        REFERENCES Product(SKU)
        ON DELETE RESTRICT
        ON UPDATE CASCADE,

    CONSTRAINT fk_inventory_warehouse
        FOREIGN KEY (Warehouse_ID)
        REFERENCES Warehouse(Warehouse_ID)
        ON DELETE RESTRICT
        ON UPDATE CASCADE,

    CONSTRAINT chk_quantity
        CHECK (Quantity >= 0)
) ENGINE=InnoDB;

show tables;
-- task3

INSERT INTO Supplier (Supplier_ID, Supplier_Name, Supplier_Phone)
VALUES
('S01', 'ABC Traders', '9876543210'),
('S02', 'XYZ Supplies', '9876501234'),
('S03', 'Prime Wholesale', '9876522222'),
('S04', 'City Traders', '9876544444'),
('S05', 'Smart Distributors', '9876555555'),
('S06', 'Global Supplies', '9876511111'),
('S07', 'Metro Traders', '9876523333'),
('S08', 'Fresh Wholesale', '9876533333'),
('S09', 'National Suppliers', '9876543333'),
('S10', 'Universal Traders', '9876553333');

INSERT INTO Category (Category_ID, Category_Name)
VALUES
('C01', 'Electronics'),
('C02', 'Accessories'),
('C03', 'Furniture'),
('C04', 'Clothing'),
('C05', 'Stationery'),
('C06', 'Appliances'),
('C07', 'Sports'),
('C08', 'Books'),
('C09', 'Groceries'),
('C10', 'Toys');

INSERT INTO Warehouse (Warehouse_ID, Warehouse_Name)
VALUES
('W01', 'Chennai'),
('W02', 'Coimbatore'),
('W03', 'Madurai'),
('W04', 'Salem'),
('W05', 'Trichy'),
('W06', 'Erode'),
('W07', 'Tirunelveli'),
('W08', 'Vellore'),
('W09', 'Thanjavur'),
('W10', 'Dindigul');

INSERT INTO Product
(SKU, Product_Name, Category_ID, Supplier_ID, Reorder_Level)
VALUES
('P101', 'Laptop', 'C01', 'S01', 5),
('P102', 'Mouse', 'C02', 'S01', 10),
('P103', 'Keyboard', 'C02', 'S02', 8),
('P104', 'Monitor', 'C01', 'S01', 5),
('P105', 'Office Chair', 'C03', 'S03', 4),
('P106', 'Desk', 'C03', 'S03', 6),
('P107', 'T-Shirt', 'C04', 'S04', 20),
('P108', 'Notebook', 'C05', 'S02', 50),
('P109', 'Mixer', 'C06', 'S05', 5),
('P110', 'Football', 'C07', 'S04', 10);

INSERT INTO Inventory (SKU, Warehouse_ID, Quantity)
VALUES
('P101', 'W01', 20),
('P101', 'W02', 5),
('P102', 'W01', 50),
('P103', 'W02', 30),
('P104', 'W01', 15),
('P104', 'W03', 5),
('P105', 'W03', 12),
('P106', 'W03', 18),
('P107', 'W02', 100),
('P108', 'W04', 200),
('P109', 'W01', 25),
('P110', 'W03', 40);

INSERT INTO Product
(SKU, Product_Name, Category_ID, Supplier_ID, Reorder_Level)
VALUES
('P101', 'Gaming Laptop', 'C01', 'S01', 5);

INSERT INTO Product
(SKU, Product_Name, Category_ID, Supplier_ID, Reorder_Level)
VALUES
('P111', 'Tablet', 'C01', 'S99', 5);

INSERT INTO Inventory
(SKU, Warehouse_ID, Quantity)
VALUES
('P102', 'W01', -10);

INSERT INTO Supplier
(Supplier_ID, Supplier_Name, Supplier_Phone)
VALUES
('S11', NULL, '9876566666');

SELECT * FROM Supplier;
SELECT * FROM Category;
SELECT * FROM Warehouse;
SELECT * FROM Product;
SELECT * FROM Inventory;

-- task 4
SELECT * FROM Supplier
WHERE Supplier_ID = 'S01';
 
update Supplier set Supplier_Phone='9876500000'
where Supplier_ID = 'S01';

SELECT * FROM Supplier
WHERE Supplier_ID = 'S01';

SELECT * FROM Product
WHERE SKU IN ('P109', 'P110');

SELECT * FROM Inventory
WHERE SKU IN ('P109', 'P110');
DELETE FROM Inventory
WHERE SKU IN ('P109', 'P110');

DELETE FROM Product
WHERE SKU IN ('P109', 'P110');

DELETE FROM Product
WHERE SKU IN ('P109', 'P110');

SELECT * FROM Product
WHERE SKU IN ('P109', 'P110');

SELECT * FROM Inventory
WHERE SKU IN ('P109', 'P110');

-- task 5
SHOW DATABASES;
USE information_schema;

SHOW TABLES;
SELECT * FROM information_schema.COLUMNS
LIMIT 5;

USE mysql;

SHOW TABLES;

USE performance_schema;
SHOW TABLES;

USE sys;
SHOW TABLES;

USE InventoryDB;
SELECT
    TABLE_NAME,
    ENGINE,
    TABLE_ROWS
FROM information_schema.TABLES
WHERE TABLE_SCHEMA = 'InventoryDB'
AND TABLE_TYPE = 'BASE TABLE';
