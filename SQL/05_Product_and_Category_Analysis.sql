
-- Project: Retail Sales Analysis
-- File: Product and Category Analysis
-- Purpose: Analyse product and category performance

USE retailsalesportfolio;


-- 1. Top 10 products by revenue
SELECT
    ProductName,
    Category,
    SUM(Quantity) AS TotalQuantitySold,
    ROUND(SUM(Sales), 2) AS TotalRevenue,
    ROUND(SUM(Profit), 2) AS TotalProfit
FROM retail_sales
WHERE OrderStatus = 'Delivered'
GROUP BY ProductName, Category
ORDER BY TotalRevenue DESC
LIMIT 10;


-- 2. Category-wise performance
SELECT
    Category,
    COUNT(DISTINCT OrderID) AS TotalOrders,
    SUM(Quantity) AS TotalUnitsSold,
    ROUND(SUM(Sales), 2) AS TotalRevenue,
    ROUND(SUM(Profit), 2) AS TotalProfit
FROM retail_sales
WHERE OrderStatus = 'Delivered'
GROUP BY Category
ORDER BY TotalRevenue DESC;


-- 3. Subcategory-wise performance
SELECT
    Category,
    SubCategory,
    SUM(Quantity) AS TotalQuantitySold,
    ROUND(SUM(Sales), 2) AS TotalRevenue,
    ROUND(SUM(Profit), 2) AS TotalProfit
FROM retail_sales
WHERE OrderStatus = 'Delivered'
GROUP BY Category, SubCategory
ORDER BY TotalRevenue DESC;


-- 4. Product-wise profit margin
SELECT
    ProductName,
    Category,
    ROUND(SUM(Sales), 2) AS TotalRevenue,
    ROUND(SUM(Profit), 2) AS TotalProfit,
    ROUND(
        SUM(Profit) / NULLIF(SUM(Sales), 0) * 100,
        2
    ) AS ProfitMarginPercentage
FROM retail_sales
WHERE OrderStatus = 'Delivered'
GROUP BY ProductName, Category
ORDER BY ProfitMarginPercentage DESC;
