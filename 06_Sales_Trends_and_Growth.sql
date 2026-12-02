
-- Project: Retail Sales Analysis
-- File: Sales Trends and Growth Analysis
-- Purpose: Analyse sales performance over time

USE retailsalesportfolio;


-- 1. Year-wise sales performance
SELECT
    YEAR(OrderDate) AS SalesYear,
    COUNT(DISTINCT OrderID) AS TotalOrders,
    ROUND(SUM(Sales), 2) AS TotalRevenue,
    ROUND(SUM(Profit), 2) AS TotalProfit
FROM retail_sales
WHERE OrderStatus = 'Delivered'
GROUP BY YEAR(OrderDate)
ORDER BY SalesYear;


-- 2. Monthly sales and profit trends
SELECT
    YEAR(OrderDate) AS SalesYear,
    MONTH(OrderDate) AS SalesMonth,
    ROUND(SUM(Sales), 2) AS MonthlyRevenue,
    ROUND(SUM(Profit), 2) AS MonthlyProfit
FROM retail_sales
WHERE OrderStatus = 'Delivered'
GROUP BY YEAR(OrderDate), MONTH(OrderDate)
ORDER BY SalesYear, SalesMonth;


-- 3. Year-over-year revenue growth
WITH YearlySales AS (
    SELECT
        YEAR(OrderDate) AS SalesYear,
        SUM(Sales) AS TotalRevenue
    FROM retail_sales
    WHERE OrderStatus = 'Delivered'
    GROUP BY YEAR(OrderDate)
),
RevenueComparison AS (
    SELECT
        SalesYear,
        TotalRevenue,
        LAG(TotalRevenue) OVER (ORDER BY SalesYear) AS PreviousYearRevenue
    FROM YearlySales
)
SELECT
    SalesYear,
    ROUND(TotalRevenue, 2) AS TotalRevenue,
    ROUND(PreviousYearRevenue, 2) AS PreviousYearRevenue,
    ROUND(
        (TotalRevenue - PreviousYearRevenue)
        / NULLIF(PreviousYearRevenue, 0) * 100,
        2
    ) AS RevenueGrowthPercentage
FROM RevenueComparison
ORDER BY SalesYear;


-- 4. Year-over-year profit growth
WITH YearlyProfit AS (
    SELECT
        YEAR(OrderDate) AS SalesYear,
        SUM(Profit) AS TotalProfit
    FROM retail_sales
    WHERE OrderStatus = 'Delivered'
    GROUP BY YEAR(OrderDate)
),
ProfitComparison AS (
    SELECT
        SalesYear,
        TotalProfit,
        LAG(TotalProfit) OVER (ORDER BY SalesYear) AS PreviousYearProfit
    FROM YearlyProfit
)
SELECT
    SalesYear,
    ROUND(TotalProfit, 2) AS TotalProfit,
    ROUND(PreviousYearProfit, 2) AS PreviousYearProfit,
    ROUND(
        (TotalProfit - PreviousYearProfit)
        / NULLIF(PreviousYearProfit, 0) * 100,
        2
    ) AS ProfitGrowthPercentage
FROM ProfitComparison
ORDER BY SalesYear;
