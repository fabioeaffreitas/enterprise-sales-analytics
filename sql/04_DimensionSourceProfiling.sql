-- Enterprise Sales Analytics | Script 04
-- Reconstructed from lab evidence; not the original script.
USE AdventureWorks2025;
GO

SELECT 'Product' AS TableName, COUNT_BIG(*) AS TotalRows FROM Production.Product UNION ALL SELECT 'Customer',COUNT_BIG(*) FROM Sales.Customer UNION ALL SELECT 'SalesTerritory',COUNT_BIG(*) FROM Sales.SalesTerritory;
GO
