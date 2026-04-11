# India Job Market Analysis 2024

## Overview
Analyzed 59,669 real job postings scraped from Naukri.com across 13 cities 
and multiple industries to identify salary benchmarks, hiring trends, 
and in-demand skills for data roles in India.

## Tools Used
- Python (Pandas, NumPy, Regex, Matplotlib, Seaborn)
- MySQL
- Power BI

## Dataset
Source: Naukri.com job postings (Kaggle)
Files: NaukriData_data_analytics.csv, NaukriData_Data_Science.csv, 
Naukri_Data_Scientist_and_Data_Analytics_Jobs_Data.csv

## Key Findings
- Bangalore has the highest number of data job postings
- Tier-1 cities pay significantly more than Tier-2 cities
- Machine Learning and SQL are the most in-demand skills
- Senior roles pay X LPA on average vs Junior roles at X LPA

## Project Structure
```
india_job_market/
├── data/
│   ├── raw/          # Original Naukri CSV files
│   └── cleaned/      # Cleaned and feature-engineered data
├── notebooks/        # Python cleaning and EDA scripts
├── sql/              # MySQL analysis queries
├── visuals/          # EDA charts
└── dashboard/        # Power BI file
```

## How to Run
1. Run notebooks/01_data_cleaning.py
2. Run notebooks/02_eda.py
3. Import cleaned CSV into MySQL
4. Run sql/analysis_queries.sql
5. Open dashboard/india_jobs.pbix in Power BI 
