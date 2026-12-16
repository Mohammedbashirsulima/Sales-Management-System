-- =============================================
-- Reporting queries for the Sales Management System
-- Run after SalesDB_Script.sql and Sample_Data.sql.
-- =============================================
USE SalesDB;
GO

-- 1. Revenue and units sold by product (best sellers first)
SELECT
    p.ProductName,
    SUM(od.Quantity)            AS UnitsSold,
    SUM(od.Quantity * p.Price)  AS Revenue
FROM OrderDetails od
JOIN Products p ON od.ProductID = p.ProductID
GROUP BY p.ProductName
ORDER BY Revenue DESC;

-- 2. Number of orders and total spend per customer
SELECT
    c.CustomerName,
    COUNT(DISTINCT o.OrderID)   AS Orders,
    SUM(od.Quantity * p.Price)  AS TotalSpent
FROM Customers c
JOIN Orders o         ON c.CustomerID = o.CustomerID
JOIN OrderDetails od  ON o.OrderID = od.OrderID
JOIN Products p       ON od.ProductID = p.ProductID
GROUP BY c.CustomerName
ORDER BY TotalSpent DESC;

-- 3. Monthly revenue
SELECT
    YEAR(o.OrderDate)           AS OrderYear,
    MONTH(o.OrderDate)          AS OrderMonth,
    SUM(od.Quantity * p.Price)  AS Revenue
FROM Orders o
JOIN OrderDetails od  ON o.OrderID = od.OrderID
JOIN Products p       ON od.ProductID = p.ProductID
GROUP BY YEAR(o.OrderDate), MONTH(o.OrderDate)
ORDER BY OrderYear, OrderMonth;

-- 4. Customers who have never placed an order
SELECT
    c.CustomerName,
    c.Email
FROM Customers c
LEFT JOIN Orders o ON c.CustomerID = o.CustomerID
WHERE o.OrderID IS NULL;

-- 5. Products that are running low on stock (15 units or fewer)
SELECT
    ProductName,
    Stock
FROM Products
WHERE Stock <= 15
ORDER BY Stock;
