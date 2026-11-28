# AquaWatch – National Groundwater Quality Intelligence Platform

**AquaWatch** is a data analytics project that explores groundwater quality across India using historical Central Ground Water Board (CGWB) data. It combines Python-based data processing, SQL Server data management, and interactive Power BI dashboards to identify monitoring patterns, chemical parameter distributions, regional differences, and data quality issues.

## Dashboard Preview

### 1. National Groundwater Monitoring Overview

Provides national monitoring coverage and state-level groundwater insights.

![National Groundwater Overview](PowerBI/Screenshots/01_National_Overview.png)

### 2. Water Quality Analysis

Explores groundwater chemical parameters, measurements, and regional water quality patterns.

![Water Quality Analysis](PowerBI/Screenshots/02_Water_Quality_Analysis.png)

### 3. Groundwater Insights & Data Quality

Highlights validation status, review-required samples, and data quality indicators.

![Groundwater Insights](PowerBI/Screenshots/03_Groundwater_Insights.png)

### Project Architecture

![AquaWatch Project Architecture](PowerBI/Screenshots/04_Project_Architecture.png)

## Project Overview

The platform analyzes groundwater monitoring records to provide insights into:

- State-wise groundwater monitoring coverage
- Historical water quality measurements
- Chemical parameter distributions
- Regional groundwater quality patterns
- Data validation and quality exceptions
- Sample completeness and measurement availability

## Technology Stack

| Technology | Purpose |
|---|---|
| Power BI | Interactive dashboards and data visualization |
| SQL Server | Data storage and relational data modeling |
| Python | Data processing and quality analysis |
| DAX | Analytical measures and dashboard calculations |
| Git & GitHub | Version control and project hosting |

## Dataset & Project Metrics

- 31 state/UT-specific raw CSV files
- 174,635 cleaned groundwater sample records
- 1,683,369 parameter measurement records
- 598 location dimension records
- 23,812 monitoring station dimension records
- 27 groundwater parameter dimension records
- Cleaned sample date coverage: 25 May 2000 – 8 May 2025

The project uses historical groundwater quality datasets from the Central Ground Water Board (CGWB).

## Data Pipeline & Architecture

```mermaid
flowchart TD
    A[CGWB Raw CSV Files] --> B[Python Data Processing]
    B --> C[Combined and Cleaned Dataset]
    C --> D[SQL Server Database]
    D --> E[Relational Data Model]
    E --> F[Power BI Dashboards]
    D --> G[SQL Analytics and Validation]
```

## SQL Analytics

Seven SQL scripts are included in the repository:

| Script | Description |
|---|---|
| 01_Database_Overview.sql | Database tables, row counts, and storage overview |
| 02_Data_Quality_Validation.sql | Data quality status and exception analysis |
| 03_Groundwater_Analytics.sql | State-wise, year-wise, and parameter analytics |
| 04_Model_Relationship_Validation.sql | Model relationship and unmatched key checks |
| 05_Advanced_Analytics.sql | CTEs, ranking, LAG, and cumulative totals |
| 06_Parameter_Statistics.sql | Parameter statistics and measurement trends |
| 07_Sample_Completeness_Analysis.sql | Missing values, duplicates, and sample completeness |

## Project Structure

```text
AquaWatch/
│
├── Data/
│   ├── Raw/
│   └── Processed/
│
├── PowerBI/
│   ├── AquaWatch_Groundwater_Quality_Analytics.pbix
│   ├── india.json
│   └── Screenshots/
│       ├── 01_National_Overview.png
│       ├── 02_Water_Quality_Analysis.png
│       └── 03_Groundwater_Insights.png
│
├── Python/
│   ├── combine_cgwb_files.py
│   ├── data_quality_audit.py
│   ├── identify_bad_values.py
│   └── import_to_sql.py
│
├── SQL/
│   ├── 01_Database_Overview.sql
│   ├── 02_Data_Quality_Validation.sql
│   ├── 03_Groundwater_Analytics.sql
│   ├── 04_Model_Relationship_Validation.sql
│   ├── 05_Advanced_Analytics.sql
│   ├── 06_Parameter_Statistics.sql
│   └── 07_Sample_Completeness_Analysis.sql
│
├── .gitignore
└── README.md
```

## Key Project Highlights

- Built an end-to-end groundwater analytics workflow.
- Processed and analyzed large-scale historical groundwater datasets.
- Designed a relational data model using SQL Server.
- Developed interactive Power BI dashboards with DAX measures.
- Performed SQL-based data validation and analytical queries.
- Visualized state-level monitoring coverage and groundwater quality indicators.
  
## Key Business Insights

The following findings were derived using SQL queries on the AquaWatch analytical database.

### 1. State-wise Monitoring Coverage

- Madhya Pradesh recorded the highest number of groundwater samples (19,230).
- Maharashtra ranked second with 18,249 samples.
- Odisha ranked third with 15,400 samples.
- The top 10 states contributed 127,235 samples, approximately 72.86% of the dataset's state-matched samples.

### 2. Groundwater Parameter Measurement Coverage

- Electrical Conductivity had the highest measurement availability, covering 173,029 samples (99.08%).
- pH measurements were available for 162,729 samples (93.18%).
- Chloride measurements covered 162,034 samples (92.78%).
- Carbonate had 120,229 measurements (68.85%) among the 10 most frequently measured parameters.

### 3. Historical Monitoring Trends

- 2016 recorded the highest annual sample count, with 10,650 samples.
- Recorded samples increased by 43.84% between 2015 and 2016.
- Annual sample counts varied across the historical period.
- The very low counts in 2024 and 2025 require further investigation because recent-year data may be incomplete.

*Note: These insights describe the available dataset and its recorded monitoring coverage. They should not be interpreted as direct measurements of national groundwater quality or actual monitoring activity without further validation.*

## Important Note

This project is intended for educational and analytical purposes. It uses historical groundwater data and does not represent real-time monitoring or replace official water quality assessments.

## Author

**Kanuguri Charan Tej**

B.Tech – Computer Science and Engineering

GitHub: [Charantejk9121](https://github.com/Charantejk9121)

[View Project Repository](https://github.com/Charantejk9121/AquaWatch-Groundwater-Intelligence)
