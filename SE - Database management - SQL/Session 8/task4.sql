
USE canteen_db;

-- Remove procedure if it already exists
DROP PROCEDURE IF EXISTS inventory_value;

DELIMITER $$

CREATE PROCEDURE inventory_value(OUT p_total DECIMAL(10,2))
BEGIN
    -- Declare variables first
    DECLARE done INT DEFAULT 0;
    DECLARE v_price DECIMAL(10,2);
    DECLARE v_stock INT;

    -- Declare cursor
    DECLARE item_cursor CURSOR FOR
        SELECT price, stock FROM menu_items;

    -- Declare handler
    DECLARE CONTINUE HANDLER FOR NOT FOUND SET done = 1;

    SET p_total = 0;

    OPEN item_cursor;

    read_loop: LOOP

        FETCH item_cursor INTO v_price, v_stock;

        IF done = 1 THEN
            LEAVE read_loop;
        END IF;

        SET p_total = p_total + (v_price * v_stock);

    END LOOP;

    CLOSE item_cursor;

END $$

DELIMITER ;

-- Call procedure
CALL inventory_value(@total);

-- Display OUT parameter
SELECT @total AS inventory_value;

-- Check using SUM
SELECT SUM(price * stock) AS total_inventory_value
FROM menu_items;
