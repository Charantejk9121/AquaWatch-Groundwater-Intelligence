
USE AquaWatchDB;
GO

-- =============================================
-- AquaWatch: Data Quality Validation
-- Purpose: Identify missing values and review
-- required records in groundwater samples
-- =============================================

-- 1. Overall data quality status distribution
SELECT
    DataQualityStatus,
    COUNT(*) AS TotalSamples,
    CAST(
        COUNT(*) * 100.0 /
        NULLIF((SELECT COUNT(*) FROM FactWaterSamples), 0)
        AS DECIMAL(6,2)
    ) AS Percentage
FROM FactWaterSamples
GROUP BY DataQualityStatus
ORDER BY TotalSamples DESC;


-- 2. Samples requiring review
SELECT
    SampleID,
    SourceSlNo,
    DataQualityStatus,
    SourceFile
FROM FactWaterSamples
WHERE DataQualityStatus = 'Requires_Review'
ORDER BY SampleID;


-- 3. Missing location information
SELECT
    COUNT(*) AS SamplesWithMissingLocation
FROM FactWaterSamples
WHERE LocationKey IS NULL;


-- 4. Missing station information
SELECT
    COUNT(*) AS SamplesWithMissingStation
FROM FactWaterSamples
WHERE StationKey IS NULL;


-- 5. Data quality exception categories
SELECT
    IssueType,
    COUNT(*) AS TotalExceptions
FROM DataQualityExceptions
GROUP BY IssueType
ORDER BY TotalExceptions DESC;
