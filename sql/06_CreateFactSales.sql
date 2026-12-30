-- Enterprise Sales Analytics
-- Definition recovered from deployed view via sp_helptext.
-- CREATE OR ALTER used for repeatable deployment.
USE AdventureWorks2025;
GO

CREATE OR ALTER VIEW analytics.vw_FactSales
AS
SELECT
    d.SalesOrderDetailID,
    h.SalesOrderID,
    CAST(h.OrderDate AS DATE) AS OrderDate,
    CAST(h.ShipDate AS DATE) AS ShipDate,
    h.CustomerID,
    h.TerritoryID,
    d.ProductID,
    h.OnlineOrderFlag,
    d.OrderQty,
    d.UnitPrice,
    d.UnitPriceDiscount,
    CAST(d.LineTotal AS DECIMAL(19,6)) AS SalesAmount
FROM Sales.SalesOrderHeader AS h
INNER JOIN Sales.SalesOrderDetail AS d
    ON h.SalesOrderID = d.SalesOrderID;
GO
