-- Enterprise Sales Analytics | Script 10
-- Reconstructed from lab evidence; not the original script.
USE AdventureWorks2025;
GO

SELECT COUNT_BIG(*) AS TotalRows, SUM(CASE WHEN p.ProductID IS NULL THEN 1 ELSE 0 END) AS MissingProduct, SUM(CASE WHEN c.CustomerID IS NULL THEN 1 ELSE 0 END) AS MissingCustomer, SUM(CASE WHEN t.TerritoryID IS NULL THEN 1 ELSE 0 END) AS MissingTerritory FROM analytics.vw_FactSales f LEFT JOIN analytics.vw_DimProduct p ON p.ProductID=f.ProductID LEFT JOIN analytics.vw_DimCustomer c ON c.CustomerID=f.CustomerID LEFT JOIN analytics.vw_DimTerritory t ON t.TerritoryID=f.TerritoryID;
GO
