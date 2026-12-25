CREATE DATABASE retaildb;
USE retaildb;

CREATE TABLE products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(50),
    category_id INT,
    stock INT,
    price DECIMAL(10,2)
) ENGINE = InnoDB;

CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    order_date DATE
) ENGINE = InnoDB;

CREATE TABLE order_items (
    order_id INT,
    product_id INT,
    quantity INT,
    unit_price DECIMAL(10,2),
    FOREIGN KEY (order_id) REFERENCES orders(order_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
) ENGINE = InnoDB;
INSERT INTO products VALUES
(101, 'Laptop', 1, 6, 50000),
(102, 'Mouse', 1, 18, 800),
(103, 'Keyboard', 1, 5, 1500),
(104, 'Monitor', 2, 8, 12000),
(105, 'Headphones', 2, 15, 2500);
SELECT * FROM products;

START TRANSACTION;

UPDATE products
SET stock = stock - 2
WHERE product_id = 101
AND stock >= 2;

UPDATE products
SET stock = stock - 1
WHERE product_id = 102
AND stock >= 1;

INSERT INTO orders VALUES
(501, 1, CURDATE());

INSERT INTO order_items VALUES
(501, 101, 2, 50000),
(501, 102, 1, 800);

COMMIT;

SELECT * FROM products;
SELECT * FROM orders;
SELECT * FROM order_items;




START TRANSACTION;

UPDATE products
SET stock = stock - 10
WHERE product_id = 101
AND stock >= 10;

-- Attempt to insert order
INSERT INTO orders VALUES
(502, 2, CURDATE());

INSERT INTO order_items VALUES
(502, 101, 10, 50000);

-- Cancel the entire transaction
ROLLBACK;



------------- task 2 -------------------------------------------------

select p.product_id,p.product_name,p.category_id,p.stock
from products p
where p.stock<(
select avg(p2.stock)
from products p2
where p2.category_id=p.category_id
);

------------- task 3 -----------------------------------------

with product_sales as(
select p.product_id,p.product_name,p.category_id,
sum(oi.quantity*oi.unit_price) as total_sales
from products p join order_items oi on
p.product_id=oi.product_id
group by p.product_id,p.product_name,p.category_id
),
ranked_products as (
select *, row_number()over(
partition by category_id order by total_sales desc)

as sales_rank
from product_sales)
SELECT *
FROM ranked_products
WHERE sales_rank <= 3;


---------- task 4 ------------------------------------
WITH monthly_sales AS (
    SELECT
        oi.product_id,
        DATE_FORMAT(o.order_date, '%Y-%m') AS sales_month,
        SUM(oi.quantity * oi.unit_price) AS total_sales
    FROM orders o
    JOIN order_items oi
        ON o.order_id = oi.order_id
    GROUP BY
        oi.product_id,
        DATE_FORMAT(o.order_date, '%Y-%m')
),
sales_report AS (
    SELECT
        product_id,
        sales_month,
        total_sales,

        LAG(total_sales) OVER (
            PARTITION BY product_id
            ORDER BY sales_month
        ) AS previous_sales,

        LEAD(total_sales) OVER (
            PARTITION BY product_id
            ORDER BY sales_month
        ) AS next_sales

    FROM monthly_sales
)
SELECT *,
       total_sales - previous_sales AS monthly_change
FROM sales_report
ORDER BY product_id, sales_month;

INSERT INTO orders VALUES
(503, 3, '2026-11-15');

INSERT INTO order_items VALUES
(503, 101, 2, 50000),
(503, 102, 3, 800);
