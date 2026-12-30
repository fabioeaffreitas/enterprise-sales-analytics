-- Enterprise Sales Analytics | Script 02
-- Reconstructed from lab evidence; not the original script.
USE AdventureWorks2025;
GO

SELECT COUNT_BIG(*) AS TotalRows, COUNT(DISTINCT CustomerID) AS TotalCustomers, MIN(OrderDate) AS FirstOrderDate, MAX(OrderDate) AS LastOrderDate, SUM(SubTotal) AS SubTotal, SUM(TaxAmt) AS TaxAmount, SUM(Freight) AS Freight, SUM(TotalDue) AS TotalDue FROM Sales.SalesOrderHeader;
GO
