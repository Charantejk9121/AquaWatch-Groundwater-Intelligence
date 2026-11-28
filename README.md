\# AquaWatch – National Groundwater Quality Intelligence Platform



AquaWatch is a data analytics project that explores groundwater quality across India using historical Central Ground Water Board (CGWB) data. It combines Python-based data processing, SQL Server data management, and interactive Power BI dashboards to identify water quality patterns, regional differences, and data quality issues.



\## Project Overview



The platform analyzes groundwater monitoring records to provide insights into:



\- State-wise groundwater monitoring coverage

\- Historical water quality measurements

\- Chemical parameter distributions

\- Regional groundwater quality patterns

\- Data validation and quality exceptions



\## Technology Stack



\- \*\*Power BI\*\* – Interactive dashboards and data visualization

\- \*\*SQL Server\*\* – Data storage and relational data modeling

\- \*\*Python\*\* – Data processing and quality analysis

\- \*\*DAX\*\* – Analytical measures and dashboard calculations



\## Project Structure



```text

AquaWatch/

├── Data/

│   ├── Raw/

│   └── Processed/

├── PowerBI/

│   └── AquaWatch\_Groundwater\_Quality\_Analytics.pbix

├── Python/

│   ├── combine\_cgwb\_files.py

│   ├── data\_quality\_audit.py

│   ├── identify\_bad\_values.py

│   └── import\_to\_sql.py

├── SQL/

├── .gitignore

└── README.md

```



\## Power BI Dashboard



The dashboard contains three analytical pages:



1\. \*\*National Groundwater Monitoring Overview\*\* – National monitoring coverage and state-level insights.

2\. \*\*Water Quality Analysis\*\* – Exploration of groundwater chemical parameters and measurements.

3\. \*\*Groundwater Insights \& Data Quality\*\* – Validation status, review-required samples, and data quality indicators.



\## Dataset



The project uses historical groundwater quality datasets from the Central Ground Water Board (CGWB).



\- 31 state/UT-specific raw CSV files

\- Approximately 174,635 groundwater sample records in the cleaned dataset

\- Approximately 1.68 million parameter measurement records in the analytical model



\## Data Pipeline



```text

CGWB Raw CSV Files

&#x20;       ↓

Python Data Processing

&#x20;       ↓

Combined and Cleaned Dataset

&#x20;       ↓

SQL Server Data Model

&#x20;       ↓

Power BI Dashboard

```



\## Important Note



This project is intended for educational and analytical purposes. It uses historical groundwater data and does not represent real-time monitoring or replace official water quality assessments.



\## Author



\*\*Kanuguri Charan Tej\*\*



B.Tech – Computer Science and Engineering



GitHub: \[Add your GitHub profile link here]



