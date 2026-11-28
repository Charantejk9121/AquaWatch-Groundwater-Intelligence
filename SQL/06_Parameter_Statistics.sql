
USE AquaWatchDB;
GO

-- =============================================
-- AquaWatch: Groundwater Parameter Statistics
-- Purpose: Explore measurement distributions
-- =============================================

-- 1. Statistical summary of each parameter
SELECT
    P.ParameterName,
    P.Unit,
    COUNT(*) AS MeasurementCount,
    COUNT(DISTINCT F.SampleID) AS UniqueSamples,
    CAST(MIN(F.MeasuredValue) AS DECIMAL(18,2)) AS MinimumValue,
    CAST(MAX(F.MeasuredValue) AS DECIMAL(18,2)) AS MaximumValue,
    CAST(AVG(F.MeasuredValue) AS DECIMAL(18,2)) AS AverageValue,
    CAST(STDEV(F.MeasuredValue) AS DECIMAL(18,2)) AS StandardDeviation
FROM FactParameterMeasurements F
INNER JOIN DimParameter P
    ON F.ParameterKey = P.ParameterKey
GROUP BY
    P.ParameterName,
    P.Unit
ORDER BY P.ParameterName;


-- 2. Identify negative measurements for review
SELECT
    P.ParameterName,
    P.Unit,
    COUNT(*) AS NegativeMeasurementCount
FROM FactParameterMeasurements F
INNER JOIN DimParameter P
    ON F.ParameterKey = P.ParameterKey
WHERE F.MeasuredValue < 0
GROUP BY
    P.ParameterName,
    P.Unit
ORDER BY NegativeMeasurementCount DESC;


-- 3. Measurement coverage by year
SELECT
    D.YearNumber,
    P.ParameterName,
    COUNT(*) AS MeasurementCount
FROM FactParameterMeasurements F
INNER JOIN DimDate D
    ON F.DateKey = D.DateKey
INNER JOIN DimParameter P
    ON F.ParameterKey = P.ParameterKey
GROUP BY
    D.YearNumber,
    P.ParameterName
ORDER BY
    D.YearNumber,
    P.ParameterName;
