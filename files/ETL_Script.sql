-- =============================================
-- Basic ETL example: load new products from a staging table
-- Steps: staging table -> validate -> load -> clean up
-- Run after SalesDB_Script.sql (and Sample_Data.sql).
-- =============================================
USE SalesDB;
GO

-- 1. Create a temporary (staging) table for the new products
CREATE TABLE TempProducts (
    ProductName NVARCHAR(100),
    Price DECIMAL(10,2),
    Stock INT
);

-- 2. Put the incoming rows in the staging table (sample rows)
INSERT INTO TempProducts (ProductName, Price, Stock) VALUES
('Webcam HD',      45.00, 40),
('Laptop Stand',   22.50, 60),
('Wireless Mouse', 18.00, 30),   -- already exists in Products
('Faulty Item',    -5.00, 10);   -- invalid price

-- 3. Validate: remove rows with a bad price or stock value
DELETE FROM TempProducts
WHERE Price <= 0 OR Stock < 0;

-- 4. Load into Products, skipping products that already exist
INSERT INTO Products (ProductName, Price, Stock)
SELECT t.ProductName, t.Price, t.Stock
FROM TempProducts t
LEFT JOIN Products p ON t.ProductName = p.ProductName
WHERE p.ProductID IS NULL;

-- 5. Clean up the staging table
DROP TABLE TempProducts;
GO
