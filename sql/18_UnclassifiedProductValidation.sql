USE AdventureWorks2025;
GO

/*
    Project: Enterprise Sales Analytics
    Purpose: Retrieve deployed analytics view definitions
*/

SELECT
    s.name AS SchemaName,
    v.name AS ViewName,
    m.definition AS ViewDefinition
FROM sys.views AS v
INNER JOIN sys.schemas AS s
    ON v.schema_id = s.schema_id
INNER JOIN sys.sql_modules AS m
    ON v.object_id = m.object_id
WHERE s.name = N'analytics'
ORDER BY v.name;