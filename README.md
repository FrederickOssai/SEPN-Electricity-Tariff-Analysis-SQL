
SEPN Electricity Tariff Analysis (2022–2025) — SQL Project
This project contains a full MySQL workflow for analysing three years of SEPN electricity tariff data (2022/23, 2023/24, and 2024/25). It includes database creation, table design, CSV imports, data cleaning, analytical queries, and aggregated results across residual charging bands.

Project Contents
1. SQL Scripts
Database creation

Table creation for each tariff year

CSV import using LOAD DATA INFILE

Data cleaning (handling NULLs, formatting issues)

Analytical queries for:

Non‑final demand counts

Final demand counts

Import fixed charges

Export fixed charges

Residual Charging Band analysis

Annual fixed charge (AFC) calculations

Multi‑year comparison using SQL views

2. Documentation
sepn_charges_tables_Frederick_ossai_group_5.pdf  
Contains screenshots, SQL code, table outputs, and full analysis.

Database Structure
Three main tables were created:

Table	Year	Key Fields
sepn_charges_2022_23_tb	2022/23	Name, Import/Export charges
sepn_charges_2023_24_tb	2023/24	Name, Residual Charging Band, Import/Export charges
sepn_charges_2024_25_tb	2024/25	Name, Residual Charging Band, Import/Export charges


A combined view (Full_3_years_charges_vw) was created to compare all three years.


Key Insights
Non‑Final Demand
2023/24: 48 customers

2024/25: 50 customers

Final Demand
2023/24: 51 customers

2024/25: 49 customers

Annual Fixed Charge (AFC) Calculations
AFC was computed using:

Code
ROUND((Import_fixed_charge / 100), 2) * 365
This allowed comparison of yearly cost changes per customer.


Residual Charging Band Analysis
Aggregated AFC totals per band (1–4) show how costs scale with demand category.
This helps identify high‑impact customers and year‑to‑year cost changes.

File Structure
Code
SEPN-Electricity-Tariff-Analysis-SQL/
│
├── data/
│   ├── sepn_charges_2022_23.csv
│   ├── sepn_charges_2023_24.csv
│   └── sepn_charges_2024_25.csv
│
├── scripts/
│   └── sepn_charges_tables.sql
│
├── documentation/
│   └── sepn_charges_tables_Frederick_ossai_group_5.pdf
│
└── README.md

Purpose of the Project
This project demonstrates:

SQL database design

Bulk data import

Multi‑year tariff analysis

Use of views for analytical reporting

Aggregation and comparison across demand bands

It is suitable for portfolio use, interviews, and showcasing SQL proficiency.

Author
Frederick Ossai  
Manchester, UK
SQL • Python • Data Analysis
