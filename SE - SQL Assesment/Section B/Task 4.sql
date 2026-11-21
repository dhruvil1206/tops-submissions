CREATE DATABASE foodapp_db;

USE foodapp_db;

-- 1. Create customers table

CREATE TABLE customers (
    customer_id INT AUTO_INCREMENT PRIMARY KEY,
    customer_name VARCHAR(100),
    wallet_balance DECIMAL(10,2)
);

-- 2. Create orders table

CREATE TABLE orders (
    order_id INT AUTO_INCREMENT PRIMARY KEY,
    customer_id INT,
    restaurant_id INT,
    amount DECIMAL(10,2),
    order_date DATE,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

-- 3. Insert sample customers

INSERT INTO customers (customer_name, wallet_balance)
VALUES
('Rahul', 5000),
('Amit', 2000),
('Priya', 1000);

-- 4. Create stored procedure

DELIMITER //

CREATE PROCEDURE place_order(
    IN p_customer_id INT,
    IN p_restaurant_id INT,
    IN p_amount DECIMAL(10,2)
)
BEGIN
    DECLARE current_balance DECIMAL(10,2);

    START TRANSACTION;

    SELECT wallet_balance
    INTO current_balance
    FROM customers
    WHERE customer_id = p_customer_id
    FOR UPDATE;

    IF current_balance IS NULL OR current_balance < p_amount OR p_amount <= 0 THEN

        ROLLBACK;

        SELECT 'Insufficient wallet balance or invalid customer/amount' AS message;

    ELSE

        UPDATE customers
        SET wallet_balance = wallet_balance - p_amount
        WHERE customer_id = p_customer_id;

        INSERT INTO orders (customer_id, restaurant_id, amount, order_date)
        VALUES (p_customer_id, p_restaurant_id, p_amount, CURDATE());

        COMMIT;

        SELECT 'Order placed successfully' AS message;

    END IF;

END //

DELIMITER ;

-- 5. Test with valid order

CALL place_order(1, 1, 1500);

-- 6. Check customer wallet balance

SELECT * FROM customers;

-- 7. Check orders

SELECT * FROM orders;

-- 8. Test with amount exceeding wallet balance

CALL place_order(3, 2, 5000);

-- 9. Check wallet balance after failed order

SELECT * FROM customers;

-- 10. Check orders after failed order

SELECT * FROM orders;