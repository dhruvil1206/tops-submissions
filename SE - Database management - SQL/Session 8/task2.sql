
USE canteen_db;

-- Change stock of items
UPDATE menu_items SET stock = 0 WHERE item_id = 1;

UPDATE menu_items SET stock = 10 WHERE item_id = 2;

UPDATE menu_items SET stock = 50 WHERE item_id = 3;

-- Create stored procedure
DELIMITER $$

CREATE PROCEDURE show_item_status(IN p_item_id INT)
BEGIN
    DECLARE item_stock INT;

    SELECT stock INTO item_stock
    FROM menu_items
    WHERE item_id = p_item_id;

    IF item_stock = 0 THEN
        SELECT 'Out of stock' AS status;

    ELSEIF item_stock < 20 THEN
        SELECT 'Low stock' AS status;

    ELSE
        SELECT 'In stock' AS status;

    END IF;

END $$

DELIMITER ;

-- Call procedure for each item
CALL show_item_status(1);

CALL show_item_status(2);

CALL show_item_status(3);
