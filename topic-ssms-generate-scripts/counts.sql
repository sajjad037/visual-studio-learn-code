/* Row counts for every user table in the CURRENT database + object summary.
   Runs unchanged against the source and any restored copy. */
SET NOCOUNT ON;
SELECT t.name AS TableName, SUM(p.rows) AS [Rows]
FROM sys.tables AS t
JOIN sys.partitions AS p ON p.object_id = t.object_id AND p.index_id IN (0, 1)
GROUP BY t.name
ORDER BY t.name;

SELECT o.type_desc AS ObjectType, COUNT(*) AS [Count]
FROM sys.objects AS o
WHERE o.is_ms_shipped = 0 AND o.type IN ('U', 'V', 'P', 'TR', 'PK', 'F', 'D', 'C')
GROUP BY o.type_desc
ORDER BY o.type_desc;

SELECT COUNT(*) AS NonClusteredIndexes
FROM sys.indexes
WHERE type = 2 AND is_primary_key = 0 AND object_id IN (SELECT object_id FROM sys.tables);
