
USE AquaWatchDB;
GO

-- =============================================
-- AquaWatch: Database Overview
-- Purpose: Inspect database tables and row counts
-- =============================================

-- 1. List all user tables
SELECT
    TABLE_SCHEMA,
    TABLE_NAME
FROM INFORMATION_SCHEMA.TABLES
WHERE TABLE_TYPE = 'BASE TABLE'
ORDER BY TABLE_NAME;


-- 2. Display row counts for all user tables
SELECT
    t.name AS TableName,
    SUM(p.rows) AS TotalRows
FROM sys.tables t
INNER JOIN sys.partitions p
    ON t.object_id = p.object_id
WHERE
    t.is_ms_shipped = 0
    AND p.index_id IN (0, 1)
GROUP BY t.name
ORDER BY TotalRows DESC;


-- 3. Display total database size
EXEC sp_spaceused;
