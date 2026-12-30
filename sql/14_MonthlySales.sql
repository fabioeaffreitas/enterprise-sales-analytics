-- Enterprise Sales Analytics | Script 14
-- Reconstructed from lab evidence; not the original script.
USE AdventureWorks2025;
GO

SELECT CONVERT(char(7),f.OrderDate,120) AS YearMonth,COUNT_BIG(*) AS TotalRows,COUNT(DISTINCT f.SalesOrderID) AS TotalOrders,COUNT(DISTINCT f.ProductID) AS ProductsSold,SUM(f.OrderQty) AS UnitsSold,CAST(SUM(f.SalesAmount) AS decimal(19,2)) AS TotalSales FROM analytics.vw_FactSales f GROUP BY CONVERT(char(7),f.OrderDate,120) ORDER BY YearMonth;
GO
