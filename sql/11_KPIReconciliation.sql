-- Enterprise Sales Analytics | Script 11
-- Reconstructed from lab evidence; not the original script.
USE AdventureWorks2025;
GO

SELECT COUNT_BIG(*) AS TotalRows,COUNT(DISTINCT SalesOrderID) AS TotalOrders,COUNT(DISTINCT CustomerID) AS TotalCustomers,COUNT(DISTINCT ProductID) AS ProductsSold,SUM(OrderQty) AS UnitsSold,SUM(SalesAmount) AS TotalSales,CAST(SUM(SalesAmount)/NULLIF(COUNT(DISTINCT SalesOrderID),0) AS decimal(19,2)) AS AverageOrderValue FROM analytics.vw_FactSales;
GO
