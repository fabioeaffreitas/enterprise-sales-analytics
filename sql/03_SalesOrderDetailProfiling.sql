-- Enterprise Sales Analytics | Script 03
-- Reconstructed from lab evidence; not the original script.
USE AdventureWorks2025;
GO

SELECT COUNT_BIG(*) AS TotalRows, COUNT(DISTINCT SalesOrderID) AS TotalOrders, COUNT(DISTINCT ProductID) AS ProductsSold, SUM(OrderQty) AS UnitsSold, SUM(LineTotal) AS TotalSales FROM Sales.SalesOrderDetail;
GO
