
DROP DATABASE IF EXISTS canteen_db;

CREATE DATABASE canteen_db;

USE canteen_db;

-- Create menu_items table
CREATE TABLE menu_items (
    item_id INT PRIMARY KEY,
    item_name VARCHAR(50),
    price INT,
    stock INT
);

-- Create orders table
CREATE TABLE orders (
    order_id INT AUTO_INCREMENT PRIMARY KEY,
    item_id INT,
    quantity INT,
    order_date DATE,
    FOREIGN KEY (item_id) REFERENCES menu_items(item_id)
);

-- Insert 6 fictional canteen items
INSERT INTO menu_items (item_id, item_name, price, stock)
VALUES
(1, 'Samosa', 15, 50),
(2, 'Vada Pav', 20, 40),
(3, 'Sandwich', 50, 30),
(4, 'Tea', 10, 100),
(5, 'Cold Coffee', 60, 25),
(6, 'Pizza', 80, 20);
