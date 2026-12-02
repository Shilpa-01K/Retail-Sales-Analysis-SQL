
-- Project: Retail Sales Analysis
-- File: Customer Analysis
-- Purpose: Understand customer purchasing behaviour

USE retailsalesportfolio;


-- 1. Top 10 customers by revenue
SELECT
    CustomerID,
    CustomerName,
    COUNT(DISTINCT OrderID) AS TotalOrders,
    ROUND(SUM(Sales), 2) AS TotalRevenue
FROM retail_sales
WHERE OrderStatus = 'Delivered'
GROUP BY CustomerID, CustomerName
ORDER BY TotalRevenue DESC
LIMIT 10;


-- 2. Identify repeat customers
SELECT
    CustomerID,
    CustomerName,
    COUNT(DISTINCT OrderID) AS TotalOrders
FROM retail_sales
WHERE OrderStatus = 'Delivered'
GROUP BY CustomerID, CustomerName
HAVING COUNT(DISTINCT OrderID) > 1
ORDER BY TotalOrders DESC;


-- 3. Customer segmentation
SELECT
    CustomerID,
    CustomerName,
    COUNT(DISTINCT OrderID) AS TotalOrders,
    CASE
        WHEN COUNT(DISTINCT OrderID) >= 5
            THEN 'High Frequency'
        WHEN COUNT(DISTINCT OrderID) BETWEEN 2 AND 4
            THEN 'Repeat Customer'
        ELSE 'One-Time Customer'
    END AS CustomerSegment
FROM retail_sales
WHERE OrderStatus = 'Delivered'
GROUP BY CustomerID, CustomerName
ORDER BY TotalOrders DESC;


-- 4. Customer summary
SELECT
    COUNT(*) AS TotalCustomers,
    SUM(CASE WHEN TotalOrders = 1 THEN 1 ELSE 0 END)
        AS OneTimeCustomers,
    SUM(CASE WHEN TotalOrders > 1 THEN 1 ELSE 0 END)
        AS RepeatCustomers
FROM (
    SELECT
        CustomerID,
        COUNT(DISTINCT OrderID) AS TotalOrders
    FROM retail_sales
    WHERE OrderStatus = 'Delivered'
    GROUP BY CustomerID
) AS CustomerOrders;
