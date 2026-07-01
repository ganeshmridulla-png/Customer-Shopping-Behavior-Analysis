# Customer Purchase Behavior & Reorder Analysis

## Project Overview

This project analyzes customer shopping behavior using the Instacart Market Basket Analysis dataset to uncover insights into purchasing patterns, reorder behavior, product popularity, and shopping trends.

As an aspiring Data Analyst, I developed this end-to-end analytics project to demonstrate practical skills in data cleaning, feature engineering, exploratory data analysis (EDA), SQL-based business analysis, and preparation of datasets for business intelligence dashboards.

---

# Objectives

- Analyze customer purchasing behavior
- Identify repeat purchase (reorder) patterns
- Discover high-performing products and departments
- Understand customer shopping trends
- Perform SQL-based business analysis
- Prepare datasets for Tableau dashboard development

---

# Tools & Technologies

- Python (Pandas, NumPy)
- MySQL
- Tableau (Dashboard Development - Upcoming)
- Jupyter Notebook
- Visual Studio Code
- Git & GitHub

---

# Project Workflow

## 1. Data Loading & Cleaning

The project began by loading multiple relational Instacart datasets and preparing them for analysis.

Tasks performed:

- Loaded multiple CSV datasets
- Performed data quality checks
- Handled missing values
- Removed duplicate records
- Merged datasets into a single analytical dataset

**Output**

- `cleaned_data.csv`

---

## 2. Feature Engineering

Created customer-level and product-level analytical features.

### Customer Features

- Total Orders
- Average Basket Size
- Reorder Rate
- Recency

### Product Features

- Product Popularity
- Product Reorder Rate

**Outputs**

- `user_features.csv`
- `product_features.csv`

---

## 3. Exploratory Data Analysis (EDA)

Performed exploratory analysis to better understand customer purchasing behavior.

Analysis included:

- Orders by Hour of Day
- Orders by Day of Week
- Department Distribution
- Top Selling Products
- Product Reorder Analysis
- Customer Purchasing Patterns

The findings from EDA were later used to guide SQL analysis.

---

## 4. SQL Business Analysis
Note:
-- The current SQL analysis is based on the processed sample
-- imported into MySQL. Some query thresholds have been
-- adjusted to suit the sample size. When using the complete
-- Instacart dataset, thresholds can be increased for more
-- representative business insights.
-- =========================================================

USE instacart_analysis;

Business-focused SQL queries were written using MySQL to answer key business questions.

Completed SQL analyses include:

- Top Categories by Order Volume
- Top Ordered Products
- Product Reorder Rate
- Peak Shopping Hours
- Orders by Day of Week
- Customer Order Frequency
- Average Basket Size
- Department Reorder Rate
- Top Aisles
- Customer Segmentation
- Top Customers by Products Purchased
- Department Popularity Percentage

SQL outputs were exported as CSV files for future dashboard development.

---

## 5. Tableau Dashboard (Upcoming)

The processed datasets and SQL outputs will be used to develop interactive Tableau dashboards covering:

- Customer Shopping Patterns
- Product Performance
- Customer Segmentation
- Reorder Behavior
- Department Performance
- Business KPIs

---

#  Dataset Information

This project uses the **Instacart Market Basket Analysis** dataset.

Due to the large size of the original dataset, it is not included in this repository.

## Original Dataset

https://drive.google.com/drive/folders/1ANqZGfsHE-rDKLAxpJi-9QuTcDUOT0KB?usp=share_link

---

#  Processed Datasets

The following datasets were generated during preprocessing and feature engineering.

### Python Outputs

- cleaned_data.csv
- user_features.csv
- product_features.csv

### SQL Outputs

- top_departments.csv
- top_products.csv
- top_reordered_products.csv
- peak_hours.csv
- orders_by_day.csv
- customer_order_frequency.csv
- basket_size.csv
- department_reorder_rate.csv
- top_aisles.csv
- customer_segments.csv
- top_customers.csv
- department_popularity_percentage.csv

Processed datasets can be downloaded here:

https://drive.google.com/drive/folders/1jNI618Lpcd0hsJ0sa8Iz26pc-6G1XFOi?usp=share_link

---

# SQL Business Insights

The cleaned dataset was imported into MySQL to perform business-focused analysis.

### Query 1 — Top Categories by Order Volume

**Business Question**

Which product departments receive the highest number of product orders?

**Key Insight**

Produce recorded the highest order volume in the current analysis sample.

---

### Query 2 — Top Ordered Products

**Business Question**

Which products are purchased most frequently?

**Key Insight**

Identified the highest-demand products based on customer purchase frequency.

---

### Query 3 — Product Reorder Rate

**Business Question**

Which products have the highest customer reorder rates?

**Key Insight**

Identified products with strong repeat purchase behavior, indicating higher customer loyalty.

---

### Query 4 — Peak Shopping Hours

**Business Question**

During which hours do customers place the most orders?

**Key Insight**

Identified peak shopping hours to support staffing and operational planning.

---

### Query 5 — Orders by Day of Week

**Business Question**

Which day of the week receives the highest customer orders?

**Key Insight**

Analyzed weekly purchasing trends to identify high-traffic shopping days.

---

### Query 6 — Customer Order Frequency

Identified the most active customers based on the number of unique orders placed.

---

### Query 7 — Average Basket Size

Calculated the number of products purchased in each order to understand customer purchasing behavior.

---

### Query 8 — Department Reorder Rate

Compared reorder behavior across departments to identify categories with stronger customer loyalty.

---

### Query 9 — Top Aisles

Analyzed aisle-level purchasing trends to identify the most popular store sections.

---

### Query 10 — Customer Segmentation

Segmented customers into Gold, Silver, and Bronze categories based on purchase frequency and reorder behavior.

---

### Query 11 — Top Customers by Products Purchased

Identified customers with the highest product purchase volume and average products per order.

---

### Query 12 — Department Popularity Percentage

Calculated each department's contribution to overall product orders for executive-level reporting.

---

# Repository Structure

```
Customer-Shopping-Behavior-Analysis/
│
├── Data/
├── Notebook/
│   ├── instacart_analysis.ipynb
│   ├── feature_engineering.ipynb
│   └── EDA.ipynb
│
├── SQL/
│   ├── database_setup.sql
│   └── analysis_queries.sql
│
├── outputs/
│   ├── cleaned_data.csv
│   ├── user_features.csv
│   ├── product_features.csv
│   ├── top_departments.csv
│   ├── top_products.csv
│   ├── top_reordered_products.csv
│   ├── peak_hours.csv
│   ├── orders_by_day.csv
│   ├── customer_order_frequency.csv
│   ├── basket_size.csv
│   ├── department_reorder_rate.csv
│   ├── top_aisles.csv
│   ├── customer_segments.csv
│   ├── top_customers.csv
│   └── department_popularity_percentage.csv
│
├── Dashboards/
├── Images/
├── README.md
└── .gitignore
```

---

# SQL Files

### database_setup.sql

Creates the MySQL database and table structure required before importing the cleaned dataset.

### analysis_queries.sql

Contains business-focused SQL queries used to analyze customer purchasing behavior, reorder patterns, shopping trends, customer segmentation, and product performance.

---

# 🚀 Future Improvements

Planned enhancements include:

- Market Basket Analysis (Apriori Algorithm)
- Association Rule Mining
- Interactive Tableau Dashboards
- Executive Dashboard Story
- Business Recommendations
- Customer Lifetime Value (CLV) Analysis

---

# Author

**Mridulla Ganeshkumar**

Master of Professional Studies – Data Analytics

GitHub:
https://github.com/ganeshmridulla-png