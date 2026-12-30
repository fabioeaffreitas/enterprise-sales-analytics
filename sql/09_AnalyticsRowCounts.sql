-- Enterprise Sales Analytics | Script 09
-- Reconstructed from lab evidence; not the original script.
USE AdventureWorks2025;
GO

SELECT 'FactSales' AS TableName, COUNT_BIG(*) AS TotalRows FROM analytics.vw_FactSales
UNION ALL
SELECT 'DimProduct' AS TableName, COUNT_BIG(*) AS TotalRows FROM analytics.vw_DimProduct
UNION ALL
SELECT 'DimCustomer' AS TableName, COUNT_BIG(*) AS TotalRows FROM analytics.vw_DimCustomer
UNION ALL
SELECT 'DimTerritory' AS TableName, COUNT_BIG(*) AS TotalRows FROM analytics.vw_DimTerritory;
GO
