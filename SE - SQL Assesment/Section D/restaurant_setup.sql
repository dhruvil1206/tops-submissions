CREATE DATABASE restaurant_db;

USE restaurant_db;

CREATE TABLE restaurants (
    restaurant_id INT PRIMARY KEY,
    restaurant_name VARCHAR(100)
);

CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    restaurant_id INT,
    order_date DATE,
    total_amount DECIMAL(10,2),
    FOREIGN KEY (restaurant_id) REFERENCES restaurants(restaurant_id)
);

INSERT INTO restaurants VALUES
(1, 'Pizza House'),
(2, 'Burger Point'),
(3, 'Food Corner');

INSERT INTO orders VALUES
(101, 1, '2026-01-05', 500),
(102, 1, '2026-01-10', 700),
(103, 1, '2026-01-15', 300),
(104, 2, '2026-01-08', 400),
(105, 2, '2026-02-12', 600),
(106, 3, '2026-02-15', 800);