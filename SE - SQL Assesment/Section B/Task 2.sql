CREATE DATABASE foodapp_db;

USE foodapp_db;

CREATE TABLE orders (
    order_id INT AUTO_INCREMENT PRIMARY KEY,
    restaurant_id INT,
    customer_name VARCHAR(100),
    total_amount DECIMAL(10,2),
    order_date DATE
);

INSERT INTO orders (restaurant_id, customer_name, total_amount, order_date)
VALUES
(1, 'Rahul', 1200, '2026-11-01'),
(1, 'Amit', 1800, '2026-11-03'),
(1, 'Priya', 1500, '2026-11-05'),
(2, 'Dhruv', 2500, '2026-11-06'),
(2, 'Karan', 3000, '2026-11-08'),
(2, 'Riya', 1800, '2026-11-10'),
(3, 'Jay', 2200, '2026-11-11'),
(3, 'Meet', 2800, '2026-11-12'),
(3, 'Neha', 1500, '2026-11-14'),
(4, 'Aarav', 3500, '2026-11-15'),
(4, 'Krish', 2500, '2026-11-17'),
(4, 'Anaya', 2000, '2026-11-19');

-- 1. Total revenue and average order value per restaurant

SELECT
    restaurant_id,
    SUM(total_amount) AS total_revenue,
    AVG(total_amount) AS average_order_value
FROM orders
GROUP BY restaurant_id;

-- 2. Restaurants whose total revenue exceeds Rs 5000

SELECT
    restaurant_id,
    SUM(total_amount) AS total_revenue
FROM orders
GROUP BY restaurant_id
HAVING SUM(total_amount) > 5000;

-- 3. Retrieve 5 most recent orders

SELECT *
FROM orders
ORDER BY order_date DESC
LIMIT 5;