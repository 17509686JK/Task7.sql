
-- Task 7: Creating Views

-- Optional DB creation
-- DROP DATABASE IF EXISTS views_lab;
-- CREATE DATABASE views_lab;
-- USE views_lab;

-- 1) Create base tables
CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    name VARCHAR(100),
    city VARCHAR(100)
);

CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    order_date DATE,
    amount DECIMAL(10,2),
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

-- 2) Sample data
INSERT INTO customers VALUES
(1, 'Aarav', 'Chennai'),
(2, 'Diya', 'Bengaluru'),
(3, 'Ishaan', 'Hyderabad');

INSERT INTO orders VALUES
(101, 1, '2025-07-01', 2500.00),
(102, 1, '2025-07-05', 1200.00),
(103, 2, '2025-07-10', 3200.00),
(104, 3, '2025-07-11', 800.00);

-- 3) Simple view: customer orders
CREATE VIEW customer_orders AS
SELECT c.customer_id, c.name, o.order_id, o.amount
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id;

-- 4) View with filter
CREATE VIEW high_value_orders AS
SELECT order_id, customer_id, amount
FROM orders
WHERE amount > 2000
WITH CHECK OPTION;

-- 5) Using the views
SELECT * FROM customer_orders;
SELECT * FROM high_value_orders;

-- 6) Dropping a view
-- DROP VIEW high_value_orders;

-- 7) Complex view example
CREATE VIEW customer_total_spend AS
SELECT c.customer_id, c.name, SUM(o.amount) AS total_spent
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.name;

SELECT * FROM customer_total_spend;
