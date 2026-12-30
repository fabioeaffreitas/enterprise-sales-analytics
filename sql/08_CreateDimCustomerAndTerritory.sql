-- Enterprise Sales Analytics
-- Definition recovered from deployed view via sp_helptext.
-- CREATE OR ALTER used for repeatable deployment.
USE AdventureWorks2025;
GO

CREATE OR ALTER VIEW analytics.vw_DimCustomer
AS
SELECT
    c.CustomerID,
    c.AccountNumber,
    CASE
        WHEN c.StoreID IS NOT NULL THEN 'Store'
        ELSE 'Individual'
    END AS CustomerType,
    COALESCE(
        s.Name,
        NULLIF(
            TRIM(CONCAT(p.FirstName, ' ', p.LastName)),
            ''
        ),
        'Unknown'
    ) AS CustomerName
FROM Sales.Customer AS c
LEFT JOIN Person.Person AS p
    ON c.PersonID = p.BusinessEntityID
LEFT JOIN Sales.Store AS s
    ON c.StoreID = s.BusinessEntityID;
GO

CREATE OR ALTER VIEW analytics.vw_DimTerritory
AS
SELECT
    TerritoryID,
    Name AS TerritoryName,
    CountryRegionCode,
    [Group] AS TerritoryGroup
FROM Sales.SalesTerritory;
GO
