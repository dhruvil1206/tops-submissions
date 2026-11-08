
USE canteen_db;

-- Drop existing trigger
DROP TRIGGER IF EXISTS trg_reduce_stock;

DELIMITER $$

-- Create AFTER INSERT trigger
CREATE TRIGGER trg_reduce_stock
AFTER INSERT ON orders
FOR EACH ROW
BEGIN
    UPDATE menu_items
    SET stock = stock - NEW.quantity
    WHERE item_id = NEW.item_id;
END $$

DELIMITER ;

-- Remove old procedure
DROP PROCEDURE IF EXISTS place_order;

DELIMITER $$

-- Create updated place_order procedure
CREATE PROCEDURE place_order(
    IN p_item_id INT,
    IN p_qty INT
)
BEGIN
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        SELECT 'Order failed' AS message;
    END;

    START TRANSACTION;

    INSERT INTO orders (item_id, quantity, order_date)
    VALUES (p_item_id, p_qty, CURDATE());

    COMMIT;

    SELECT 'Order placed successfully' AS message;

END $$

DELIMITER ;

-- Check stock before order
SELECT * FROM menu_items WHERE item_id = 1;

-- Place order of 3 plates
CALL place_order(1, 3);

-- Check stock after order
SELECT * FROM menu_items WHERE item_id = 1;

-- Check orders
SELECT * FROM orders;
