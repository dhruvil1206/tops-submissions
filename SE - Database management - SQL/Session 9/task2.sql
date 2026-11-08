
USE canteen_db;

START TRANSACTION;

-- Insert first order
INSERT INTO orders (item_id, quantity, order_date)
VALUES (1, 2, CURDATE());

-- Insert second order
INSERT INTO orders (item_id, quantity, order_date)
VALUES (2, 3, CURDATE());

-- Create savepoint
SAVEPOINT order_savepoint;

-- Insert mistaken third order
INSERT INTO orders (item_id, quantity, order_date)
VALUES (3, 500, CURDATE());

-- Rollback mistaken order
ROLLBACK TO order_savepoint;

-- Commit transaction
COMMIT;

-- Display orders
SELECT * FROM orders;
