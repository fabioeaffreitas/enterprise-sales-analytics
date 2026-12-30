-- Enterprise Sales Analytics | Script 01
-- Reconstructed from lab evidence; not the original script.
USE AdventureWorks2025;
GO

SELECT s.name AS SchemaName,t.name AS TableName,SUM(p.rows) AS TotalRows FROM sys.tables t JOIN sys.schemas s ON s.schema_id=t.schema_id JOIN sys.partitions p ON p.object_id=t.object_id AND p.index_id IN (0,1) GROUP BY s.name,t.name ORDER BY s.name,t.name;
GO
