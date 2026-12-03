
-- Project: Retail Sales Analysis
-- File: Exploratory Data Analysis
-- Purpose: Understand overall business performance

USE retailsalesportfolio;


-- 1. Overall order and sales performance
SELECT
    COUNT(DISTINCT OrderID) AS TotalOrders,
    COUNT(DISTINCT CustomerID) AS TotalCustomers,
    SUM(Quantity) AS TotalUnitsSold,
    ROUND(SUM(Sales), 2) AS TotalSales,
    ROUND(SUM(Profit), 2) AS TotalProfit,
    ROUND(AVG(Sales), 2) AS AverageOrderValue
FROM retail_sales;


-- 2. Order status distribution
SELECT
    OrderStatus,
    COUNT(*) AS TotalOrders,
    ROUND(SUM(Sales), 2) AS TotalSales
FROM retail_sales
GROUP BY OrderStatus
ORDER BY TotalOrders DESC;


-- 3. Regional sales performance
SELECT
    Region,
    COUNT(DISTINCT OrderID) AS TotalOrders,
    ROUND(SUM(Sales), 2) AS TotalSales,
    ROUND(SUM(Profit), 2) AS TotalProfit
FROM retail_sales
WHERE OrderStatus = 'Delivered'
GROUP BY Region
ORDER BY TotalSales DESC;


-- 4. Category-wise sales performance
SELECT
    Category,
    COUNT(DISTINCT OrderID) AS TotalOrders,
    SUM(Quantity) AS TotalUnitsSold,
    ROUND(SUM(Sales), 2) AS TotalSales,
    ROUND(SUM(Profit), 2) AS TotalProfit
FROM retail_sales
WHERE OrderStatus = 'Delivered'
GROUP BY Category
ORDER BY TotalSales DESC;


-- 5. Top 10 products by revenue
SELECT
    ProductName,
    Category,
    SUM(Quantity) AS TotalQuantitySold,
    ROUND(SUM(Sales), 2) AS TotalSales,
    ROUND(SUM(Profit), 2) AS TotalProfit
FROM retail_sales
WHERE OrderStatus = 'Delivered'
GROUP BY ProductName, Category
ORDER BY TotalSales DESC
LIMIT 10;


-- 6. Monthly sales trend
SELECT
    YEAR(OrderDate) AS SalesYear,
    MONTH(OrderDate) AS SalesMonth,
    ROUND(SUM(Sales), 2) AS MonthlySales,
    ROUND(SUM(Profit), 2) AS MonthlyProfit
FROM retail_sales
WHERE OrderStatus = 'Delivered'
GROUP BY YEAR(OrderDate), MONTH(OrderDate)
ORDER BY SalesYear, SalesMonth;
