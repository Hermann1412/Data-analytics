USE DataWarehouse

-- Explore all Object in Db
SELECT * FROM INFORMATION_SCHEMA.TABLES

-- Explore All Columns in the Db
SELECT * FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_NAME = 'dim_customers'

-- Explore All Countries our customers come from
SELECT DISTINCT country FROM gold.dim_customers
