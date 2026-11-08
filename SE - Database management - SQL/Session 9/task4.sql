USE canteen_db;

-- Test 1: Valid order
-- ChatGPT expected: Order inserted successfully and stock decreases by 2.
-- MySQL actual: Write your actual result after running.

CALL place_order(1, 2);

SELECT * FROM menu_items WHERE item_id = 1;


-- Test 2: Invalid item
-- ChatGPT expected: Foreign key error because item_id 99 does not exist. No stock changes.
-- MySQL actual: Write your actual result after running.

CALL place_order(99, 2);

SELECT * FROM menu_items;


-- Test 3: Savepoint and rollback
-- ChatGPT expected: Third order is rolled back. Only the first two new orders remain.
-- MySQL actual: Write your actual result after running.

START TRANSACTION;

INSERT INTO orders (item_id, quantity, order_date)
VALUES (1, 1, CURDATE());

INSERT INTO orders (item_id, quantity, order_date)
VALUES (2, 2, CURDATE());

SAVEPOINT order_savepoint;

INSERT INTO orders (item_id, quantity, order_date)
VALUES (3, 500, CURDATE());

ROLLBACK TO order_savepoint;

COMMIT;

SELECT * FROM orders;