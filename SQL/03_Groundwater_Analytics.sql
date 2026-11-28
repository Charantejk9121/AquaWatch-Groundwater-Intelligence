
USE AquaWatchDB;
GO

-- =============================================
-- AquaWatch: Groundwater Analytics
-- Purpose: Analyze groundwater data using SQL
-- =============================================

-- 1. Total groundwater samples by state
SELECT
    L.StateName,
    COUNT(*) AS TotalSamples
FROM FactWaterSamples F
INNER JOIN DimLocation L
    ON F.LocationKey = L.LocationKey
GROUP BY L.StateName
ORDER BY TotalSamples DESC;


-- 2. Year-wise groundwater monitoring trend
SELECT
    D.YearNumber,
    COUNT(*) AS TotalSamples
FROM FactWaterSamples F
INNER JOIN DimDate D
    ON F.DateKey = D.DateKey
GROUP BY D.YearNumber
ORDER BY D.YearNumber;


-- 3. Average chemical measurements by parameter
SELECT
    P.ParameterName,
    P.Unit,
    COUNT(*) AS MeasurementCount,
    CAST(AVG(F.MeasuredValue) AS DECIMAL(18,2))
        AS AverageMeasuredValue
FROM FactParameterMeasurements F
INNER JOIN DimParameter P
    ON F.ParameterKey = P.ParameterKey
GROUP BY
    P.ParameterName,
    P.Unit
ORDER BY AverageMeasuredValue DESC;


-- 4. Top 10 groundwater monitoring stations
SELECT TOP 10
    S.StationName,
    S.StateName,
    S.DistrictName,
    COUNT(*) AS TotalSamples
FROM FactWaterSamples F
INNER JOIN DimStation S
    ON F.StationKey = S.StationKey
GROUP BY
    S.StationName,
    S.StateName,
    S.DistrictName
ORDER BY TotalSamples DESC;


-- 5. Measurement coverage by parameter
SELECT
    P.ParameterName,
    COUNT(*) AS AvailableMeasurements,
    COUNT(DISTINCT F.SampleID) AS SamplesMeasured
FROM FactParameterMeasurements F
INNER JOIN DimParameter P
    ON F.ParameterKey = P.ParameterKey
GROUP BY P.ParameterName
ORDER BY AvailableMeasurements DESC;
