USE [sales raw data analytics];
GO
--
BULK INSERT dbo.customers_raw_data
FROM 'C:\data\customers_raw.csv'
WITH (
     FIRSTROW = 2,
    FIELDTERMINATOR = ',',
    ROWTERMINATOR = '\n',
    TABLOCK
);

BULK INSERT dbo.products_raw_data
FROM 'C:\data\products_raw.csv'
WITH (
     FIRSTROW = 2,
    FIELDTERMINATOR = ',',
    ROWTERMINATOR = '\n',
    TABLOCK
);

BULK INSERT dbo.sales_raw_data
FROM 'C:\data\sales_raw.csv'
WITH (
     FIRSTROW = 2,
    FIELDTERMINATOR = ',',
    ROWTERMINATOR= '\n',
    TABLOCK
);

