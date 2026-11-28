
USE AquaWatchDB;
GO

-- =============================================
-- AquaWatch: Model Relationship Validation
-- Purpose: Inspect relationships and identify
-- unmatched dimension keys
-- =============================================

-- 1. Existing foreign key relationships
SELECT
    fk.name AS ForeignKeyName,
    OBJECT_NAME(fk.parent_object_id) AS FactTable,
    COL_NAME(
        fkc.parent_object_id,
        fkc.parent_column_id
    ) AS FactColumn,
    OBJECT_NAME(fk.referenced_object_id) AS DimensionTable,
    COL_NAME(
        fkc.referenced_object_id,
        fkc.referenced_column_id
    ) AS DimensionColumn
FROM sys.foreign_keys fk
INNER JOIN sys.foreign_key_columns fkc
    ON fk.object_id = fkc.constraint_object_id
ORDER BY FactTable;


-- 2. Fact samples without matching dates
SELECT COUNT(*) AS UnmatchedDateKeys
FROM FactWaterSamples F
LEFT JOIN DimDate D
    ON F.DateKey = D.DateKey
WHERE D.DateKey IS NULL;


-- 3. Fact samples without matching locations
SELECT COUNT(*) AS UnmatchedLocationKeys
FROM FactWaterSamples F
LEFT JOIN DimLocation L
    ON F.LocationKey = L.LocationKey
WHERE F.LocationKey IS NOT NULL
  AND L.LocationKey IS NULL;


-- 4. Fact samples without matching stations
SELECT COUNT(*) AS UnmatchedStationKeys
FROM FactWaterSamples F
LEFT JOIN DimStation S
    ON F.StationKey = S.StationKey
WHERE F.StationKey IS NOT NULL
  AND S.StationKey IS NULL;


-- 5. Parameter measurements without matching parameters
SELECT COUNT(*) AS UnmatchedParameterKeys
FROM FactParameterMeasurements F
LEFT JOIN DimParameter P
    ON F.ParameterKey = P.ParameterKey
WHERE P.ParameterKey IS NULL;
