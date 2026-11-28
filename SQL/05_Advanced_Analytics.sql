
USE AquaWatchDB;
GO

-- =============================================
-- AquaWatch: Advanced SQL Analytics
-- Concepts: CTEs, Window Functions, RANK,
--           Running Totals and Percentages
-- =============================================


-- 1. Rank states by groundwater sample count
WITH StateSamples AS
(
    SELECT
        L.StateName,
        COUNT(*) AS TotalSamples
    FROM FactWaterSamples F
    INNER JOIN DimLocation L
        ON F.LocationKey = L.LocationKey
    GROUP BY L.StateName
)
SELECT
    StateName,
    TotalSamples,
    RANK() OVER (
        ORDER BY TotalSamples DESC
    ) AS StateRank
FROM StateSamples
ORDER BY StateRank;


-- 2. Year-wise samples with previous-year comparison
WITH YearlySamples AS
(
    SELECT
        D.YearNumber,
        COUNT(*) AS TotalSamples
    FROM FactWaterSamples F
    INNER JOIN DimDate D
        ON F.DateKey = D.DateKey
    GROUP BY D.YearNumber
)
SELECT
    YearNumber,
    TotalSamples,
    LAG(TotalSamples) OVER (
        ORDER BY YearNumber
    ) AS PreviousYearSamples
FROM YearlySamples
ORDER BY YearNumber;


-- 3. Percentage contribution of each state
WITH StateSamples AS
(
    SELECT
        L.StateName,
        COUNT(*) AS TotalSamples
    FROM FactWaterSamples F
    INNER JOIN DimLocation L
        ON F.LocationKey = L.LocationKey
    GROUP BY L.StateName
)
SELECT
    StateName,
    TotalSamples,
    CAST(
        TotalSamples * 100.0 /
        SUM(TotalSamples) OVER ()
        AS DECIMAL(6,2)
    ) AS SamplePercentage
FROM StateSamples
ORDER BY SamplePercentage DESC;


-- 4. Top 3 chemical parameters by measurement count
WITH ParameterCounts AS
(
    SELECT
        P.ParameterName,
        COUNT(*) AS MeasurementCount
    FROM FactParameterMeasurements F
    INNER JOIN DimParameter P
        ON F.ParameterKey = P.ParameterKey
    GROUP BY P.ParameterName
),
RankedParameters AS
(
    SELECT
        ParameterName,
        MeasurementCount,
        DENSE_RANK() OVER (
            ORDER BY MeasurementCount DESC
        ) AS ParameterRank
    FROM ParameterCounts
)
SELECT
    ParameterName,
    MeasurementCount,
    ParameterRank
FROM RankedParameters
WHERE ParameterRank <= 3
ORDER BY ParameterRank;


-- 5. Running total of groundwater samples by year
WITH YearlySamples AS
(
    SELECT
        D.YearNumber,
        COUNT(*) AS TotalSamples
    FROM FactWaterSamples F
    INNER JOIN DimDate D
        ON F.DateKey = D.DateKey
    GROUP BY D.YearNumber
)
SELECT
    YearNumber,
    TotalSamples,
    SUM(TotalSamples) OVER (
        ORDER BY YearNumber
        ROWS BETWEEN UNBOUNDED PRECEDING
        AND CURRENT ROW
    ) AS CumulativeSamples
FROM YearlySamples
ORDER BY YearNumber;
