-- Enterprise Sales Analytics
-- Definition recovered from deployed view via sp_helptext.
-- CREATE OR ALTER used for repeatable deployment.
USE AdventureWorks2025;
GO

CREATE OR ALTER VIEW analytics.vw_DimProduct
AS
SELECT
    p.ProductID,
    p.Name AS ProductName,
    p.ProductNumber,
    COALESCE(p.Color, 'Unknown') AS Color,
    COALESCE(p.Size, 'Unknown') AS ProductSize,
    p.StandardCost,
    p.ListPrice,
    COALESCE(ps.Name, 'Unclassified') AS Subcategory,
    COALESCE(pc.Name, 'Unclassified') AS Category
FROM Production.Product AS p
LEFT JOIN Production.ProductSubcategory AS ps
    ON p.ProductSubcategoryID = ps.ProductSubcategoryID
LEFT JOIN Production.ProductCategory AS pc
    ON ps.ProductCategoryID = pc.ProductCategoryID;
GO
