USE AdventureWorks2022;
GO

-- Q1: Find all orders for a specific customer (example: CustomerID 29825)
SELECT soh.SalesOrderID, soh.OrderDate, soh.CustomerID, sod.ProductID, sod.OrderQty, sod.LineTotal
FROM Sales.SalesOrderHeader AS soh
JOIN Sales.SalesOrderDetail AS sod
    ON soh.SalesOrderID = sod.SalesOrderID
WHERE soh.CustomerID = 29825;


EXEC sp_helpindex 'Sales.SalesOrderHeader';

DROP INDEX IX_SalesOrderHeader_CustomerID
ON Sales.SalesOrderHeader;
GO

CREATE NONCLUSTERED INDEX IX_SalesOrderHeader_CustomerID
ON Sales.SalesOrderHeader (CustomerID);
GO


CREATE NONCLUSTERED INDEX IX_SalesOrderHeader_CustomerID_Test
ON Sales.SalesOrderHeader (CustomerID);
GO


SELECT soh.SalesOrderID, soh.OrderDate, soh.CustomerID, sod.ProductID, sod.OrderQty, sod.LineTotal
FROM Sales.SalesOrderHeader AS soh
JOIN Sales.SalesOrderDetail AS sod
    ON soh.SalesOrderID = sod.SalesOrderID
WHERE soh.CustomerID = 29825;

SELECT YEAR(OrderDate) AS OrderYear, SUM(TotalDue) AS TotalSales
FROM Sales.SalesOrderHeader
GROUP BY YEAR(OrderDate)
ORDER BY OrderYear;

CREATE NONCLUSTERED INDEX IX_SalesOrderHeader_OrderDate
ON Sales.SalesOrderHeader (OrderDate);

-- Q2: Get all orders shipped to a specific region
SELECT soh.SalesOrderID, soh.ShipMethodID, soh.ShipDate, soh.Status
FROM Sales.SalesOrderHeader AS soh
JOIN Purchasing.ShipMethod AS sm
    ON soh.ShipMethodID = sm.ShipMethodID
WHERE sm.Name = 'CARGO TRANSPORT 5';

CREATE NONCLUSTERED INDEX IX_SalesOrderHeader_ShipMethodID
ON Sales.SalesOrderHeader (ShipMethodID);
GO

