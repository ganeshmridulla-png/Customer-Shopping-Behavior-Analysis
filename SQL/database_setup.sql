-- =========================================================
-- Customer Purchase Behavior & Reorder Analysis
-- Database Setup
-- Author: Mridulla Ganeshkumar
-- Description:
-- Creates the database and table required for SQL analysis.
-- Run this script only once before importing cleaned_data.csv.
-- =========================================================

-- Create the database (only if it doesn't already exist)
CREATE DATABASE IF NOT EXISTS instacart_analysis;

-- Select the database
USE instacart_analysis;

-- Drop the table if you want to recreate it (Optional)
-- Uncomment the next line only if rebuilding the table
-- DROP TABLE IF EXISTS cleaned_data;

-- Create the cleaned_data table
CREATE TABLE IF NOT EXISTS cleaned_data (
    order_id INT,
    product_id INT,
    add_to_cart_order INT,
    reordered TINYINT,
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

-- =========================================================
-- Import Instructions (MySQL Workbench)
-- =========================================================
--
-- 1. Open MySQL Workbench
-- 2. Select the 'instacart_analysis' schema
-- 3. Right-click Tables
-- 4. Choose 'Table Data Import Wizard'
-- 5. Select cleaned_data.csv
-- 6. Import into the existing table: cleaned_data
--
-- =========================================================