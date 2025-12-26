# Sales Insights Dashboard

## Project Overview
This project demonstrates an end-to-end **Sales Insights Dashboard** using SQL Server and Power BI.  
It covers data ingestion, cleaning, exploratory data analysis (EDA), KPI calculation, customer segmentation, and dashboard creation.

---

## Folder Structure

- **sql/**: SQL scripts for creating tables, cleaning data, EDA, KPIs, and additional queries.
- **data/**: Raw and cleaned CSV files.
- **powerbi/**: Power BI dashboard file.
- **docs/**: Notes, methodology, and additional documentation.

---

## Steps to Run the Project

1. **Create the Database and Tables**
   - Run `sql/01_create_tables.sql` in SQL Server.

2. **Load Raw Data**
   - Place CSVs in a server-accessible folder.
   - Use `BULK INSERT` or Import Wizard to populate `dbo.customers_raw`, `dbo.products_raw`, `dbo.sales_raw`.

3. **Data Cleaning**
   - Run `sql/02_data_cleaning.sql` to create cleaned tables with deduplication and foreign key constraints.

4. **Exploratory Data Analysis**
   - Execute `sql/03_eda.sql` to understand the data distribution and trends.

5. **Calculate KPIs**
   - Run `sql/04_kpi.sql` to compute metrics like total sales, average order value, and customer segmentation.

6. **Additional Queries**
   - Use `sql/05_additional_queries.sql` for extra insights, e.g., top products per region, trends, and customer segment analysis.

7. **Power BI Dashboard**
   - Connect Power BI to the cleaned tables or views.
   - Build visuals like sales trends, top products, customer segments, and regional insights.

---

## Notes
- Ensure SQL Server has read permissions for CSV files.
- All cleaned tables are stored in the `SalesInsightsDB` database under the `dbo` schema.
- Customer and product names are numeric IDs for easier analysis.

