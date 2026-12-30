-- Enterprise Sales Analytics | Script 16
-- Reconstructed from lab evidence; not the original script.
USE AdventureWorks2025;
GO

SELECT t.TerritoryID,t.TerritoryName,t.CountryRegionCode,t.TerritoryGroup,COUNT_BIG(*) AS TotalRows,COUNT(DISTINCT f.SalesOrderID) AS TotalOrders,COUNT(DISTINCT f.CustomerID) AS TotalCustomers,SUM(f.OrderQty) AS UnitsSold,CAST(SUM(f.SalesAmount) AS decimal(19,2)) AS TotalSales FROM analytics.vw_FactSales f JOIN analytics.vw_DimTerritory t ON t.TerritoryID=f.TerritoryID GROUP BY t.TerritoryID,t.TerritoryName,t.CountryRegionCode,t.TerritoryGroup ORDER BY TotalSales DESC;
GO
