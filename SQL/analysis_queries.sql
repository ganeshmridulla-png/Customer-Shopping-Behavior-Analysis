
-- Database: MySQL
-- This script is written using MySQL syntax and was executed
-- using MySQL Workbench.
-- =========================================================

USE instacart_analysis;

-- ==========================================
-- Query 1: Top Categories by Order Volume
-- Business Question:
-- Which departments have the highest product-level order activity?
-- ==========================================
SELECT
    department,
    COUNT(*) AS total_order_rows
FROM cleaned_data
GROUP BY department
ORDER BY total_order_rows DESC;
-- =========================================================
-- Query 2: Top 10 Most Ordered Products
-- Business Question:
-- Which products are purchased most frequently by customers?
--
-- Business Value:
-- Helps identify best-selling products for inventory planning,
-- promotions, and demand forecasting.
-- =========================================================

SELECT
    product_name,
    COUNT(*) AS total_orders
FROM cleaned_data
GROUP BY product_name
ORDER BY total_orders DESC
LIMIT 10;
SELECT
    product_name,
    COUNT(*) AS total_orders
FROM cleaned_data
GROUP BY product_name
ORDER BY total_orders DESC
LIMIT 10;
-- =========================================================
-- Query 3: Product Reorder Rate
-- Business Question:
-- Which products have the highest reorder rates?
--
-- Business Value:
-- Identifies products that customers repeatedly purchase,
-- helping businesses understand customer loyalty and
-- prioritize high-retention products.
--
-- Note:
-- A minimum order threshold of 2 is used because the current
-- SQL table contains a smaller sample of the processed dataset.
-- =========================================================

SELECT
    product_name,
    COUNT(*) AS total_orders,
    SUM(reordered) AS reordered_orders,
    ROUND((SUM(reordered) / COUNT(*)) * 100, 2) AS reorder_rate
FROM cleaned_data
GROUP BY product_name
HAVING COUNT(*) >= 2
ORDER BY reorder_rate DESC, total_orders DESC
LIMIT 10;

-- =========================================================
-- Query 4: Peak Shopping Hours
-- Business Question:
-- During which hours of the day do customers place the most orders?
--
-- Business Value:
-- Helps identify peak shopping periods, supporting staffing,
-- delivery planning, and promotional timing decisions.
-- =========================================================

SELECT
    order_hour_of_day,
    COUNT(DISTINCT order_id) AS total_orders
FROM cleaned_data
GROUP BY order_hour_of_day
ORDER BY total_orders DESC;
-- =========================================================

-- Query 5: Orders by Day of Week
-- Business Question:
-- Which days of the week receive the highest number of orders?
--
-- Business Value:
-- Helps identify busy shopping days for staffing,
-- marketing campaigns, and delivery planning.
--
-- Note:

-- In the Instacart dataset:
-- 0 = Sunday
-- 1 = Monday
-- 2 = Tuesday
-- 3 = Wednesday
-- 4 = Thursday
-- 5 = Friday
-- 6 = Saturday
-- =========================================================

SELECT
    order_dow,
    COUNT(DISTINCT order_id) AS total_orders
FROM cleaned_data
GROUP BY order_dow
ORDER BY total_orders DESC;
-- =========================================================

-- Query 6: Customer Order Frequency
-- Business Question:
-- Which customers have placed the highest number of orders?
--
-- Business Value:
-- Identifies highly active customers, helping businesses
-- understand customer engagement and design loyalty programs.
-- =========================================================

SELECT
    user_id,
    COUNT(DISTINCT order_id) AS total_orders
FROM cleaned_data
GROUP BY user_id
ORDER BY total_orders DESC
LIMIT 10;
-- =========================================================

-- Query 7: Average Basket Size
-- Business Question:
-- What is the average number of products purchased per order?
--
-- Business Value:
-- Measures customer basket size, helping businesses understand
-- purchasing behavior and identify opportunities for
-- cross-selling and bundle promotions.
-- =========================================================

SELECT
    order_id,
    COUNT(product_id) AS basket_size
FROM cleaned_data
GROUP BY order_id
ORDER BY basket_size DESC;
-- =========================================================

-- Query 8: Department Reorder Rate
-- Business Question:
-- Which departments have the highest customer reorder rates?
--
-- Business Value:
-- Helps identify departments with the strongest customer
-- loyalty and repeat purchasing behavior.
-- =========================================================

SELECT
    department,
    COUNT(*) AS total_orders,
    SUM(reordered) AS reordered_orders,
    ROUND((SUM(reordered) / COUNT(*)) * 100, 2) AS reorder_rate
FROM cleaned_data
GROUP BY department
ORDER BY reorder_rate DESC;
-- =========================================================

-- Query 9: Top Aisles by Order Volume
-- Business Question:
-- Which aisles receive the highest number of customer orders?
--
-- Business Value:
-- Identifies the most popular store aisles, helping businesses
-- optimize store layout, shelf allocation, and inventory planning.
-- =========================================================

SELECT
    aisle,
    COUNT(*) AS total_orders
FROM cleaned_data
GROUP BY aisle
ORDER BY total_orders DESC
LIMIT 10;
-- =========================================================
-- Query 10: Customer Segmentation
-- Business Question:
-- How can customers be segmented based on order frequency
-- and reorder behavior?
--
-- Business Value:
-- Helps identify loyal, regular, and occasional customers,
-- supporting personalized marketing, retention strategies,
-- and customer relationship management.
--
-- Note:
-- Segmentation thresholds are adjusted for the current SQL
-- sample size. With the full dataset, thresholds can be
-- increased for more robust segmentation.
-- =========================================================

SELECT
    user_id,
    COUNT(DISTINCT order_id) AS total_orders,
    COUNT(product_id) AS total_products_purchased,
    ROUND(AVG(reordered) * 100, 2) AS reorder_rate,
    CASE
        WHEN COUNT(DISTINCT order_id) >= 3 
             AND AVG(reordered) >= 0.60 THEN 'Gold Customer'
        WHEN COUNT(DISTINCT order_id) >= 2 
             AND AVG(reordered) >= 0.40 THEN 'Silver Customer'
        ELSE 'Bronze Customer'
    END AS customer_segment
FROM cleaned_data
GROUP BY user_id
ORDER BY total_orders DESC, reorder_rate DESC;

SELECT
    user_id,
    COUNT(DISTINCT order_id) AS total_orders,
    COUNT(product_id) AS total_products_purchased,
    ROUND(AVG(reordered) * 100, 2) AS reorder_rate,
    CASE
        WHEN COUNT(DISTINCT order_id) >= 3 
             AND AVG(reordered) >= 0.60 THEN 'Gold Customer'
        WHEN COUNT(DISTINCT order_id) >= 2 
             AND AVG(reordered) >= 0.40 THEN 'Silver Customer'
        ELSE 'Bronze Customer'
    END AS customer_segment
FROM cleaned_data
GROUP BY user_id
ORDER BY total_orders DESC, reorder_rate DESC;
-- =========================================================

-- Query 11: Top Customers by Products Purchased
-- Business Question:
-- Which customers purchased the highest number of products?
--
-- Business Value:
-- Identifies customers with high purchase volume, helping
-- businesses understand high-engagement users and potential
-- loyalty program targets.
-- =========================================================

SELECT
    user_id,
    COUNT(product_id) AS total_products_purchased,
    COUNT(DISTINCT order_id) AS total_orders,
    ROUND(COUNT(product_id) / COUNT(DISTINCT order_id), 2) AS avg_products_per_order
FROM cleaned_data
GROUP BY user_id
ORDER BY total_products_purchased DESC
LIMIT 10;
-- =========================================================
-- Query 12: Department Popularity Percentage
-- Business Question:
-- What percentage of total product orders belongs to each
-- department?
--
-- Business Value:
-- Measures each department's contribution to overall product
-- orders, supporting category management, inventory planning,
-- and executive reporting.
-- =========================================================

SELECT
    department,
    COUNT(*) AS total_orders,
    ROUND(
        COUNT(*) * 100.0 /
        (SELECT COUNT(*) FROM cleaned_data),
        2
    ) AS percentage_of_orders
FROM cleaned_data
GROUP BY department
ORDER BY percentage_of_orders DESC;

SELECT
    department,
    COUNT(*) AS total_orders,
    ROUND(
        COUNT(*) * 100.0 /
        (SELECT COUNT(*) FROM cleaned_data),
        2
    ) AS percentage_of_orders
FROM cleaned_data
GROUP BY department
ORDER BY percentage_of_orders DESC;