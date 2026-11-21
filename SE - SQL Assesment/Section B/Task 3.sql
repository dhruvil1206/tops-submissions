CREATE DATABASE foodapp_db;

USE foodapp_db;

-- 1. Create restaurants table

CREATE TABLE restaurants (
    restaurant_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    city VARCHAR(50)
);

-- 2. Create menu_items table

CREATE TABLE menu_items (
    item_id INT AUTO_INCREMENT PRIMARY KEY,
    restaurant_id INT,
    item_name VARCHAR(100),
    price DECIMAL(10,2),
    category VARCHAR(50),
    FOREIGN KEY (restaurant_id) REFERENCES restaurants(restaurant_id)
);

-- 3. Insert restaurants

INSERT INTO restaurants (name, city)
VALUES
('Honest', 'Ahmedabad'),
('Dominos', 'Surat'),
('Punjabi Tadka', 'Vadodara'),
('La Pinoz', 'Ahmedabad'),
('South Kitchen', 'Surat');

-- 4. Insert menu items

INSERT INTO menu_items (restaurant_id, item_name, price, category)
VALUES
(1, 'Pav Bhaji', 120, 'Fast Food'),
(1, 'Dosa', 100, 'South Indian'),
(1, 'Sandwich', 90, 'Snacks'),

(2, 'Margherita Pizza', 250, 'Pizza'),
(2, 'Farmhouse Pizza', 350, 'Pizza'),
(2, 'Garlic Bread', 150, 'Snacks'),

(3, 'Paneer Tikka', 220, 'Starter'),
(3, 'Dal Makhani', 180, 'Main Course'),
(3, 'Butter Naan', 40, 'Bread'),

(4, 'Cheese Pizza', 280, 'Pizza'),
(4, 'Veggie Pizza', 320, 'Pizza'),
(4, 'Pasta', 200, 'Italian');

-- 5. INNER JOIN: Display restaurants with their menu items

SELECT
    restaurants.name AS restaurant_name,
    menu_items.item_name,
    menu_items.price
FROM restaurants
INNER JOIN menu_items
ON restaurants.restaurant_id = menu_items.restaurant_id;

-- 6. LEFT JOIN: Display all restaurants including restaurants without menu items

SELECT
    restaurants.name AS restaurant_name,
    menu_items.item_name,
    menu_items.price
FROM restaurants
LEFT JOIN menu_items
ON restaurants.restaurant_id = menu_items.restaurant_id;

-- 7. Create VIEW: Restaurant menu summary

CREATE VIEW restaurant_menu_summary AS
SELECT
    restaurants.name AS restaurant_name,
    COUNT(menu_items.item_id) AS total_menu_items,
    AVG(menu_items.price) AS average_item_price
FROM restaurants
LEFT JOIN menu_items
ON restaurants.restaurant_id = menu_items.restaurant_id
GROUP BY restaurants.restaurant_id, restaurants.name;

-- 8. Display VIEW

SELECT * FROM restaurant_menu_summary;