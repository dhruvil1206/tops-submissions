USE restaurant_db;

DELIMITER //

DROP PROCEDURE IF EXISTS restaurant_monthly_summary //

CREATE PROCEDURE restaurant_monthly_summary(
    IN p_restaurant_id INT,
    IN p_month_number INT
)
BEGIN

    IF p_month_number < 1 OR p_month_number > 12 THEN

        SELECT 'Invalid month number. Enter month between 1 and 12.' AS message;

    ELSEIF NOT EXISTS (
        SELECT 1
        FROM restaurants
        WHERE restaurant_id = p_restaurant_id
    ) THEN

        SELECT 'Restaurant does not exist.' AS message;

    ELSEIF NOT EXISTS (
        SELECT 1
        FROM orders
        WHERE restaurant_id = p_restaurant_id
        AND MONTH(order_date) = p_month_number
    ) THEN

        SELECT 'No orders found for this restaurant in the selected month.' AS message;

    ELSE

        SELECT
            restaurant_id,
            COUNT(order_id) AS total_orders,
            SUM(total_amount) AS total_revenue,
            AVG(total_amount) AS average_order_value
        FROM orders
        WHERE restaurant_id = p_restaurant_id
        AND MONTH(order_date) = p_month_number
        GROUP BY restaurant_id;

    END IF;

END //

DELIMITER ;