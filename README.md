# Retail Sales Analysis Using SQL

## Project Overview
This project analyses retail sales data using MySQL to understand sales performance, customer purchasing behaviour, product performance, regional trends, and business profitability.

The project demonstrates practical SQL skills through data quality checks, exploratory data analysis, aggregations, joins-free analytical queries, subqueries, CTEs, and window functions.

## Dataset Description
- **Dataset:** Retail Sales Dataset
- **Records:** 2,500
- **Time Period:** January 2024 – December 2025
- **Customers:** 400 customer IDs
- **Products:** 15 product IDs
- **Regions:** 4

**Note:** This is a synthetic dataset created for educational and portfolio purposes. It does not represent actual company transactions. Profit values are simulated estimates.

## Tools Used
- MySQL
- MySQL Workbench
- SQL

## Key SQL Skills
- SELECT, WHERE, ORDER BY
- GROUP BY and HAVING
- Aggregate functions
- CASE statements
- Subqueries
- Common Table Expressions (CTEs)
- Window functions (LAG)
- Date functions
- Data validation and quality checks

## Business Analysis Performed
1. Overall sales and business performance
2. Order status analysis
3. Regional sales performance
4. Product and category analysis
5. Top 10 products by revenue
6. Customer segmentation
7. Repeat customer analysis
8. Monthly and yearly sales trends
9. Revenue and profit growth
10. Profit margin analysis

## Key Findings

- Analysed 2,500 retail order records.
- Identified 2,320 delivered orders.
- Identified 399 unique customers among delivered orders.
- Total delivered-order revenue was ₹4,55,20,739.91.
- Total delivered-order profit was ₹78,37,167.18.
- Delivered-order profit margin was 17.22%.
- Revenue increased by approximately 9.87% in 2025 compared with 2024.

## Data Quality Checks
- Checked duplicate order IDs.
- Checked missing values.
- Validated numerical values.
- Verified sales calculations.
- Checked product consistency.
- Reviewed order status values.

## Project Structure

Retail_Sales_Analysis_SQL/
│
├── Dataset/
│   └── retail_sales_portfolio_dataset.csv
│
├── SQL/
│   ├── 01_Create_Database_and_Table.sql
│   ├── 02_Data_Quality_Checks.sql
│   ├── 03_Exploratory_Data_Analysis.sql
│   ├── 04_Customer_Analysis.sql
│   ├── 05_Product_and_Category_Analysis.sql
│   ├── 06_Sales_Trends_and_Growth.sql
│   └── 07_Executive_Summary.sql
│
├── Screenshots/
│
└── README.md

## How to Run the Project
1. Download or clone this repository.
2. Open MySQL Workbench.
3. Run `01_Create_Database_and_Table.sql`.
4. Import the CSV dataset into the `retailsalesportfolio.retail_sales` table using MySQL Workbench.
5. Run the remaining SQL scripts in numerical order.

## Project Objective
The objective of this project is to demonstrate practical SQL-based data analysis skills and derive meaningful business insights from retail sales data.
## Project Screenshots

The following screenshots show the SQL analysis and query results.


### 1. Overall Business Performance

![Overall Business Performance](Screenshots/01_Over%20all%20Business%20Performance.png)

### 2. Data Quality Checks

![Data Quality Checks](Screenshots/02_Data%20Quality%20Check.png)

### 3. Regional Sales Performance

![Regional Sales Performance](Screenshots/03_Regional%20Sales%20Performance.png)

### 4. Category and Product Analysis

![Category and Product Analysis](Screenshots/04_Category_Product_Analysis.png)

### 5. Monthly Sales Trend

![Monthly Sales Trend](Screenshots/05_Monthly%20Sales%20Trend.png)

### 6. Customer Analysis

![Customer Analysis](Screenshots/06_Customer%20Analysis.png)

### 7. Executive Summary

![Executive Summary](Screenshots/07_Executive%20Summary.png)

