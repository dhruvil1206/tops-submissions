CREATE DATABASE foodapp_db;

USE foodapp_db;


-- 1. CREATE RESTAURANTS TABLE

CREATE TABLE restaurants (
    restaurant_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    city VARCHAR(50) NOT NULL,
    cuisine_type VARCHAR(50) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;


-- 2. CREATE MENU_ITEMS TABLE

CREATE TABLE menu_items (
    item_id INT AUTO_INCREMENT PRIMARY KEY,
    restaurant_id INT NOT NULL,
    item_name VARCHAR(100) NOT NULL,
    price DECIMAL(10,2) NOT NULL,
    category VARCHAR(50) NOT NULL,

    FOREIGN KEY (restaurant_id)
    REFERENCES restaurants(restaurant_id)
) ENGINE=InnoDB;


-- 3. CREATE ORDERS TABLE

CREATE TABLE orders (
    order_id INT AUTO_INCREMENT PRIMARY KEY,
    customer_name VARCHAR(100) NOT NULL,
    restaurant_id INT NOT NULL,
    item_id INT NOT NULL,
    quantity INT NOT NULL,
    total_amount DECIMAL(10,2) NOT NULL,
    order_date DATE NOT NULL,

    FOREIGN KEY (restaurant_id)
    REFERENCES restaurants(restaurant_id),

    FOREIGN KEY (item_id)
    REFERENCES menu_items(item_id)
) ENGINE=InnoDB;


-- 4. CREATE ORDER_AUDIT TABLE

CREATE TABLE order_audit (
    audit_id INT AUTO_INCREMENT PRIMARY KEY,
    order_id INT NOT NULL,
    restaurant_id INT NOT NULL,
    action VARCHAR(20) NOT NULL,
    log_time DATETIME NOT NULL
) ENGINE=InnoDB;


-- 5. INSERT RESTAURANTS

INSERT INTO restaurants (name, city, cuisine_type)
VALUES
('Honest', 'Ahmedabad', 'Fast Food'),
('Dominos', 'Surat', 'Italian'),
('Punjabi Tadka', 'Vadodara', 'North Indian');


-- 6. INSERT MENU ITEMS

INSERT INTO menu_items (restaurant_id, item_name, price, category)
VALUES
(1, 'Pav Bhaji', 120, 'Fast Food'),
(1, 'Veg Sandwich', 100, 'Snacks'),
(1, 'Masala Dosa', 150, 'South Indian'),
(1, 'Paneer Pizza', 250, 'Pizza'),

(2, 'Margherita Pizza', 200, 'Pizza'),
(2, 'Farmhouse Pizza', 350, 'Pizza'),
(2, 'Garlic Bread', 120, 'Snacks'),
(2, 'Pasta', 180, 'Italian'),

(3, 'Paneer Tikka', 220, 'Starters'),
(3, 'Dal Makhani', 180, 'Main Course'),
(3, 'Butter Naan', 40, 'Main Course'),
(3, 'Veg Biryani', 200, 'Main Course');


-- 7. CREATE TRIGGER

DELIMITER //

CREATE TRIGGER after_order_insert
AFTER INSERT ON orders
FOR EACH ROW
BEGIN
    INSERT INTO order_audit
    (order_id, restaurant_id, action, log_time)
    VALUES
    (NEW.order_id, NEW.restaurant_id, 'INSERT', NOW());
END //

DELIMITER ;


-- 8. INSERT 15 SAMPLE ORDERS

INSERT INTO orders
(customer_name, restaurant_id, item_id, quantity, total_amount, order_date)
VALUES
('Rahul', 1, 1, 2, 240, '2026-11-01'),
('Amit', 1, 2, 1, 100, '2026-11-02'),
('Priya', 1, 3, 2, 300, '2026-11-03'),
('Karan', 1, 4, 1, 250, '2026-11-04'),
('Neha', 1, 1, 3, 360, '2026-11-05'),

('Dhruv', 2, 5, 2, 400, '2026-11-06'),
('Jay', 2, 6, 1, 350, '2026-11-07'),
('Meet', 2, 7, 2, 240, '2026-11-08'),
('Riya', 2, 8, 1, 180, '2026-11-09'),
('Krish', 2, 5, 3, 600, '2026-11-10'),

('Aarav', 3, 9, 2, 440, '2026-11-11'),
('Anaya', 3, 10, 1, 180, '2026-11-12'),
('Dev', 3, 11, 4, 160, '2026-11-13'),
('Meera', 3, 12, 2, 400, '2026-11-14'),
('Yash', 3, 9, 1, 220, '2026-11-15');


-- 9. CREATE RESTAURANT SALES VIEW


CREATE VIEW restaurant_sales_summary AS
SELECT
    r.name AS restaurant_name,
    COUNT(o.order_id) AS total_orders,
    COALESCE(SUM(o.total_amount), 0) AS total_revenue
FROM restaurants r
LEFT JOIN orders o
ON r.restaurant_id = o.restaurant_id
GROUP BY r.restaurant_id, r.name;


-- 10. CREATE ADD_ORDER PROCEDURE

DELIMITER //

CREATE PROCEDURE add_order(
    IN p_customer_name VARCHAR(100),
    IN p_restaurant_id INT,
    IN p_item_id INT,
    IN p_quantity INT
)
BEGIN
    DECLARE v_restaurant_count INT DEFAULT 0;
    DECLARE v_item_count INT DEFAULT 0;
    DECLARE v_price DECIMAL(10,2);
    DECLARE v_total DECIMAL(10,2);

    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        RESIGNAL;
    END;

    START TRANSACTION;

    SELECT COUNT(*)
    INTO v_restaurant_count
    FROM restaurants
    WHERE restaurant_id = p_restaurant_id;

    SELECT COUNT(*)
    INTO v_item_count
    FROM menu_items
    WHERE item_id = p_item_id
    AND restaurant_id = p_restaurant_id;

    IF v_restaurant_count = 0
       OR v_item_count = 0
       OR p_quantity <= 0
       OR p_customer_name IS NULL
       OR p_customer_name = '' THEN

        ROLLBACK;

        SELECT 'Invalid restaurant, menu item, customer or quantity'
        AS message;

    ELSE

        SELECT price
        INTO v_price
        FROM menu_items
        WHERE item_id = p_item_id
        AND restaurant_id = p_restaurant_id;

        SET v_total = v_price * p_quantity;

        INSERT INTO orders
        (customer_name, restaurant_id, item_id, quantity, total_amount, order_date)
        VALUES
        (p_customer_name, p_restaurant_id, p_item_id,
         p_quantity, v_total, CURDATE());

        COMMIT;

        SELECT 'Order added successfully' AS message,
               v_total AS total_amount;

    END IF;

END //

DELIMITER ;


-- 11. TEST ADD_ORDER PROCEDURE

CALL add_order('Dhruvil', 1, 1, 2);

-- Invalid restaurant test

CALL add_order('Rahul', 10, 1, 2);


-- 12. DISPLAY ALL RESTAURANTS

SELECT * FROM restaurants;


-- 13. DISPLAY ALL MENU ITEMS


SELECT * FROM menu_items;


-- 14. DISPLAY ALL ORDERS

SELECT * FROM orders;



-- 15. DISPLAY RESTAURANT SALES SUMMARY

SELECT * FROM restaurant_sales_summary;


-- 16. DISPLAY ORDER AUDIT LOG


SELECT * FROM order_audit;


-- 17. DISPLAY RESTAURANT AND MENU DETAILS

SELECT
    r.name AS restaurant_name,
    m.item_name,
    m.price,
    m.category
FROM restaurants r
INNER JOIN menu_items m
ON r.restaurant_id = m.restaurant_id;


-- 18. DISPLAY RESTAURANT-WISE ORDERS

SELECT
    r.name AS restaurant_name,
    o.customer_name,
    o.quantity,
    o.total_amount,
    o.order_date
FROM restaurants r
INNER JOIN orders o
ON r.restaurant_id = o.restaurant_id;