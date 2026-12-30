-- Enterprise Sales Analytics | Script 15
-- Reconstructed from lab evidence; not the original script.
USE AdventureWorks2025;
GO

SELECT p.Category,COUNT_BIG(*) AS TotalRows,COUNT(DISTINCT f.SalesOrderID) AS TotalOrders,COUNT(DISTINCT f.ProductID) AS ProductsSold,SUM(f.OrderQty) AS UnitsSold,CAST(SUM(f.SalesAmount) AS decimal(19,2)) AS TotalSales FROM analytics.vw_FactSales f JOIN analytics.vw_DimProduct p ON p.ProductID=f.ProductID GROUP BY p.Category ORDER BY TotalSales DESC;
GO
