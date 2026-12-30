-- Enterprise Sales Analytics | Script 13
-- Reconstructed from lab evidence; not the original script.
USE AdventureWorks2025;
GO

WITH Annual AS (SELECT YEAR(OrderDate) AS SalesYear,SUM(SalesAmount) AS TotalSales FROM analytics.vw_FactSales GROUP BY YEAR(OrderDate)), Prior AS (SELECT *,LAG(TotalSales) OVER (ORDER BY SalesYear) AS SalesPY FROM Annual) SELECT SalesYear,CAST(TotalSales AS decimal(19,2)) AS TotalSales,CAST(SalesPY AS decimal(19,2)) AS SalesPY,CAST(100.0*(TotalSales-SalesPY)/NULLIF(SalesPY,0) AS decimal(19,2)) AS SalesYoYPercent FROM Prior ORDER BY SalesYear;
GO
