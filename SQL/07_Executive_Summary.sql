
-- Project: Retail Sales Analysis
-- File: Executive Summary
-- Purpose: Summarise key business performance metrics

USE retailsalesportfolio;


-- 1. Overall business KPIs (Delivered orders)
SELECT
    COUNT(DISTINCT OrderID) AS TotalOrders,
    COUNT(DISTINCT CustomerID) AS TotalCustomers,
    SUM(Quantity) AS TotalUnitsSold,
    ROUND(SUM(Sales), 2) AS TotalRevenue,
    ROUND(SUM(Profit), 2) AS TotalProfit,
    ROUND(AVG(Sales), 2) AS AverageOrderValue
FROM retail_sales
WHERE OrderStatus = 'Delivered';


-- 2. Overall profit margin
SELECT
    ROUND(SUM(Sales), 2) AS TotalRevenue,
    ROUND(SUM(Profit), 2) AS TotalProfit,
    ROUND(
        SUM(Profit) / NULLIF(SUM(Sales), 0) * 100,
        2
    ) AS ProfitMarginPercentage
FROM retail_sales
WHERE OrderStatus = 'Delivered';


-- 3. Year-wise business performance
SELECT
    YEAR(OrderDate) AS SalesYear,
    COUNT(DISTINCT OrderID) AS TotalOrders,
    ROUND(SUM(Sales), 2) AS TotalRevenue,
    ROUND(SUM(Profit), 2) AS TotalProfit
FROM retail_sales
WHERE OrderStatus = 'Delivered'
GROUP BY YEAR(OrderDate)
ORDER BY SalesYear;


-- 4. Order status summary
SELECT
    OrderStatus,
    COUNT(*) AS TotalOrders,
    ROUND(SUM(Sales), 2) AS TotalSales,
    ROUND(SUM(Profit), 2) AS TotalProfit
FROM retail_sales
GROUP BY OrderStatus
ORDER BY TotalOrders DESC;


-- 5. Regional performance
SELECT
    Region,
    COUNT(DISTINCT OrderID) AS TotalOrders,
    ROUND(SUM(Sales), 2) AS TotalRevenue,
    ROUND(SUM(Profit), 2) AS TotalProfit
FROM retail_sales
WHERE OrderStatus = 'Delivered'
GROUP BY Region
ORDER BY TotalRevenue DESC;
