# Sales Management System: SQL Server

A relational SQL Server database for a small business, with an entity relationship diagram (ERD), SQL reporting queries and a basic ETL example that loads new products.

**Tools:** Microsoft SQL Server · SQL Server Management Studio (SSMS) · T-SQL · Database design · ETL

![Entity relationship diagram](erd.png)

---

## What This Project Does

A small business needs one place to keep its customers, products and orders, and a way to answer simple sales questions such as "which product earns the most?" or "who are our best customers?". This project:

1. **Designs the database** with four linked tables.
2. **Answers business questions** with SQL queries (joins, grouping, totals).
3. **Loads new products** from a staging table with a basic ETL script.

## Database Design

| Table | Purpose | Key columns |
|---|---|---|
| `Customers` | Who buys | `CustomerID` (PK), CustomerName, Email, Phone |
| `Products` | What is sold | `ProductID` (PK), ProductName, Price, Stock |
| `Orders` | One row per order | `OrderID` (PK), `CustomerID` (FK), OrderDate |
| `OrderDetails` | The products inside each order | `OrderDetailID` (PK), `OrderID` (FK), `ProductID` (FK), Quantity |

**Relationships:** one customer has many orders, one order has many order lines, and one product appears in many order lines. `OrderDetails` links `Orders` and `Products`, which allows an order to contain several products.

## Repository Contents

Run the scripts in this order:

| Step | File | What it does |
|---|---|---|
| 1 | `SalesDB_Script.sql` | Creates the `SalesDB` database and the four tables, plus two starter queries |
| 2 | `Sample_Data.sql` | Inserts fictional sample data (6 customers, 7 products, 9 orders, 19 order lines) |
| 3 | `Reporting_Queries.sql` | Five reporting queries (results below) |
| 4 | `ETL_Script.sql` | Loads new products through a staging table |
| | `erd.png` | The entity relationship diagram |

**How to run:** open SSMS, connect to a SQL Server instance, then open and run each script in the order above (run each one on a fresh instance, because the scripts create objects).

## Sample Results

The results below use the fictional data in `Sample_Data.sql`. Total revenue across all orders is **4,654.50**.

### 1. Revenue and units sold by product
```sql
SELECT p.ProductName, SUM(od.Quantity) AS UnitsSold, SUM(od.Quantity * p.Price) AS Revenue
FROM OrderDetails od
JOIN Products p ON od.ProductID = p.ProductID
GROUP BY p.ProductName
ORDER BY Revenue DESC;
```
| Product | Units sold | Revenue |
|---|---:|---:|
| Laptop | 4 | 3,000.00 |
| Monitor 24-inch | 5 | 800.00 |
| Headset | 6 | 228.00 |
| Mechanical Keyboard | 3 | 165.00 |
| Wireless Mouse | 9 | 162.00 |
| Desk Lamp | 6 | 150.00 |
| USB-C Cable | 23 | 149.50 |

### 2. Orders and total spend per customer
```sql
SELECT c.CustomerName, COUNT(DISTINCT o.OrderID) AS Orders, SUM(od.Quantity * p.Price) AS TotalSpent
FROM Customers c
JOIN Orders o        ON c.CustomerID = o.CustomerID
JOIN OrderDetails od ON o.OrderID = od.OrderID
JOIN Products p      ON od.ProductID = p.ProductID
GROUP BY c.CustomerName
ORDER BY TotalSpent DESC;
```
| Customer | Orders | Total spent |
|---|---:|---:|
| Omar Khaled | 2 | 1,722.00 |
| Ahmed Hassan | 3 | 1,337.00 |
| Youssef Adel | 1 | 788.00 |
| Sara Ali | 2 | 666.00 |
| Mona Ibrahim | 1 | 141.50 |

### 3. Monthly revenue
| Month | Revenue |
|---|---:|
| January 2026 | 1,395.00 |
| February 2026 | 1,977.50 |
| March 2026 | 1,282.00 |

### 4. Customers who have never ordered (LEFT JOIN)
| Customer | Email |
|---|---|
| Nour Mahmoud | nour.mahmoud@example.com |

### 5. Products running low on stock (15 units or fewer)
| Product | Stock |
|---|---:|
| Desk Lamp | 8 |
| Laptop | 12 |

Queries 3 to 5 are in `Reporting_Queries.sql`.

**What the sample data shows:** the Laptop alone brings in about 64% of revenue, Omar Khaled is the top customer, February is the strongest month, one customer has not ordered yet, and two products (Desk Lamp and Laptop) need restocking.

## ETL Example

`ETL_Script.sql` follows four simple steps:

1. **Stage:** create `TempProducts` and put the incoming rows in it.
2. **Validate:** delete rows with a price of zero or less, or a negative stock.
3. **Load:** insert into `Products` only the products that do not exist yet (a `LEFT JOIN` that keeps rows with no match).
4. **Clean up:** drop the staging table.

With the sample incoming rows, **2 new products** are loaded (Webcam HD and Laptop Stand), **1 duplicate** is skipped (Wireless Mouse) and **1 invalid row** is removed (negative price).

## Possible Improvements

- Reduce `Stock` automatically when an order is placed (for example with a trigger).
- Add `NOT NULL` and `UNIQUE` constraints, such as a unique email per customer.
- Add a `CHECK` constraint so `Quantity` and `Price` must be positive.

## Skills Demonstrated

Relational database design · Primary and foreign keys · ERD design · SQL joins, `GROUP BY` and aggregate functions · Data validation · Basic ETL · Documentation

---

**Author:** Mohamed Bashier · Data Analyst · Power BI (PL-300) · Fabric Analytics Engineer (DP-600)
[LinkedIn](https://www.linkedin.com/in/mohamedbashirh-dabi)
