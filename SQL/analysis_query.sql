USE instacart_analysis;
CREATE TABLE cleaned_data (
    order_id INT,
    product_id INT,
    add_to_cart_order INT,
    reordered INT,
    user_id INT,
    eval_set VARCHAR(20),
    order_number INT,
    order_dow INT,
    order_hour_of_day INT,
    days_since_prior_order FLOAT,
    product_name VARCHAR(255),
    aisle_id INT,
    department_id INT,
    aisle VARCHAR(255),
    department VARCHAR(255)
);
-- Top categories by order volume
SELECT
    department,
    COUNT(*) AS total_orders
FROM cleaned_data
GROUP BY department
ORDER BY total_orders DESC;