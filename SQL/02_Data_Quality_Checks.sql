
-- Project: Retail Sales Analysis
-- File: Data Quality Checks
-- Purpose: Validate data quality before analysis

USE retailsalesportfolio;

-- 1. Check duplicate Order IDs
SELECT
    OrderID,
    COUNT(*) AS DuplicateCount
FROM retail_sales
GROUP BY OrderID
HAVING COUNT(*) > 1;


-- 2. Check missing values
SELECT
    SUM(CASE WHEN OrderID IS NULL THEN 1 ELSE 0 END) AS MissingOrderID,
    SUM(CASE WHEN OrderDate IS NULL THEN 1 ELSE 0 END) AS MissingOrderDate,
    SUM(CASE WHEN CustomerID IS NULL THEN 1 ELSE 0 END) AS MissingCustomerID,
    SUM(CASE WHEN CustomerName IS NULL OR TRIM(CustomerName) = '' THEN 1 ELSE 0 END) AS MissingCustomerName,
    SUM(CASE WHEN ProductName IS NULL OR TRIM(ProductName) = '' THEN 1 ELSE 0 END) AS MissingProductName,
    SUM(CASE WHEN Sales IS NULL THEN 1 ELSE 0 END) AS MissingSales
FROM retail_sales;


-- 3. Check invalid numerical values
SELECT *
FROM retail_sales
WHERE Quantity <= 0
   OR UnitPrice <= 0
   OR Sales < 0
   OR Profit < 0
   OR Discount < 0
   OR Discount > 1;


-- 4. Check sales calculation
SELECT
    OrderID,
    Quantity,
    UnitPrice,
    Discount,
    Sales,
    ROUND(Quantity * UnitPrice * (1 - Discount), 2) AS ExpectedSales
FROM retail_sales
WHERE ABS(Sales - (Quantity * UnitPrice * (1 - Discount))) > 0.02;


-- 5. Check product consistency
SELECT
    ProductID,
    COUNT(DISTINCT ProductName) AS NameCount,
    COUNT(DISTINCT Category) AS CategoryCount
FROM retail_sales
GROUP BY ProductID
HAVING COUNT(DISTINCT ProductName) > 1
    OR COUNT(DISTINCT Category) > 1;


-- 6. Check order status values
SELECT DISTINCT OrderStatus
FROM retail_sales
ORDER BY OrderStatus;
