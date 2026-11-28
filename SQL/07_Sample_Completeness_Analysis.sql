
USE AquaWatchDB;
GO

-- =============================================
-- AquaWatch: Sample Completeness Analysis
-- Purpose: Evaluate sample metadata completeness
-- =============================================

-- 1. Total records and unique sample IDs
SELECT
    COUNT(*) AS TotalSamples,
    COUNT(DISTINCT SampleID) AS UniqueSampleIDs
FROM WaterSamples_Clean;


-- 2. Missing values in important metadata columns
SELECT
    SUM(CASE WHEN Station IS NULL OR LTRIM(RTRIM(Station)) = '' THEN 1 ELSE 0 END) AS MissingStation,
    SUM(CASE WHEN State IS NULL OR LTRIM(RTRIM(State)) = '' THEN 1 ELSE 0 END) AS MissingState,
    SUM(CASE WHEN District IS NULL OR LTRIM(RTRIM(District)) = '' THEN 1 ELSE 0 END) AS MissingDistrict,
    SUM(CASE WHEN SampleDate IS NULL THEN 1 ELSE 0 END) AS MissingSampleDate,
    SUM(CASE WHEN Latitude IS NULL THEN 1 ELSE 0 END) AS MissingLatitude,
    SUM(CASE WHEN Longitude IS NULL THEN 1 ELSE 0 END) AS MissingLongitude
FROM WaterSamples_Clean;


-- 3. Groundwater sample date coverage
SELECT
    MIN(SampleDate) AS EarliestSampleDate,
    MAX(SampleDate) AS LatestSampleDate,
    COUNT(DISTINCT YEAR(SampleDate)) AS YearsCovered
FROM WaterSamples_Clean;


-- 4. Check duplicate source records
SELECT
    SourceSlNo,
    SourceFile,
    COUNT(*) AS DuplicateCount
FROM WaterSamples_Clean
GROUP BY SourceSlNo, SourceFile
HAVING COUNT(*) > 1
ORDER BY DuplicateCount DESC;


-- 5. Sample distribution by data quality status
SELECT
    DataQualityStatus,
    COUNT(*) AS TotalSamples,
    CAST(
        COUNT(*) * 100.0 /
        NULLIF((SELECT COUNT(*) FROM WaterSamples_Clean), 0)
        AS DECIMAL(6,2)
    ) AS Percentage
FROM WaterSamples_Clean
GROUP BY DataQualityStatus
ORDER BY TotalSamples DESC;
