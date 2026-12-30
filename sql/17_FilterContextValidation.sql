USE AdventureWorks2025;
GO

/*
    Project: Enterprise Sales Analytics
    Script: 17_FilterContextValidation.sql
    Purpose: Validate Power BI filter context
             against SQL Server.
*/

DECLARE @Year INT = NULL;
DECLARE @Category NVARCHAR(50) = NULL;
DECLARE @Territory NVARCHAR(50) = NULL;

SELECT
    COUNT_BIG(*) AS TotalRows,

    CAST(SUM(f.SalesAmount)
        AS DECIMAL(19,2)) AS TotalSales,

    COUNT(DISTINCT f.SalesOrderID)
        AS TotalOrders,

    SUM(f.OrderQty) AS UnitsSold,

    COUNT(DISTINCT f.CustomerID)
        AS TotalCustomers,

    CAST(
        SUM(f.SalesAmount) /
        NULLIF(COUNT(DISTINCT f.SalesOrderID), 0)
        AS DECIMAL(19,2)
    ) AS AverageOrderValue,

    COUNT(DISTINCT f.ProductID)
        AS ProductsSold

FROM analytics.vw_FactSales AS f

INNER JOIN analytics.vw_DimProduct AS p
    ON f.ProductID = p.ProductID

INNER JOIN analytics.vw_DimTerritory AS t
    ON f.TerritoryID = t.TerritoryID

WHERE
    (@Year IS NULL
        OR YEAR(f.OrderDate) = @Year)

    AND (@Category IS NULL
        OR p.Category = @Category)

    AND (@Territory IS NULL
        OR t.TerritoryName = @Territory);