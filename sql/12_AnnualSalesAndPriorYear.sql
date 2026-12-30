-- Enterprise Sales Analytics | Script 12
-- Reconstructed from lab evidence; not the original script.
USE AdventureWorks2025;
GO

WITH Annual AS (SELECT YEAR(OrderDate) AS SalesYear,SUM(SalesAmount) AS TotalSales FROM analytics.vw_FactSales GROUP BY YEAR(OrderDate)) SELECT SalesYear,CAST(TotalSales AS decimal(19,2)) AS TotalSales,CAST(LAG(TotalSales) OVER (ORDER BY SalesYear) AS decimal(19,2)) AS SalesPY FROM Annual ORDER BY SalesYear;
GO
