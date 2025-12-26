# SQL Scripts for Sales Insights Dashboard

This folder contains all SQL scripts required to build, clean, analyze, and extract insights from the Sales Insights dataset.  
The scripts are organized according to the stages of the project workflow: table creation, data cleaning, exploratory analysis, KPI calculations, and additional queries.

---

## Folder Contents

| File | Purpose |
|------|---------|
| `01_create_tables.sql` | Creates the initial raw tables (`customers_raw`, `products_raw`, `sales_raw`) with primary and foreign key constraints. |
| `02_data_cleaning.sql` | Cleans raw data, removes duplicates, handles missing or negative values, and creates final cleaned tables (`customers`, `products`, `sales`). |
| `03_eda.sql` | Exploratory Data Analysis (EDA) queries to understand distributions, trends, top customers, top products, and monthly sales. |
| `04_kpi.sql` | Computes key performance indicators (KPIs) such as total sales, average order value, customer segmentation (RFM), and monthly trends. |
| `05_additional_queries.sql` | Additional analytical queries for insights like sales by region, top products per region, and segment-wise averages. |

