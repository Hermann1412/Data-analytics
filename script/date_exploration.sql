-- Date Exploration
-- Find the date of the first and last order
SELECT order_date FROM gold.fact_sales

-- use function MIN to find the first order and call it first_order_date
-- use MAX to find the last order and call it last_order
SELECT 
MIN(order_date) AS first_order_date,
MAX(order_date) AS last_order_date
FROM gold.fact_sales

-- Then use DATEDIFF to find the timespan
SELECT 
MIN(order_date) AS first_order_date,
MAX(order_date) AS last_order_date,
DATEDIFF(year, MIN(order_date), MAX(order_date)) AS order_range_years,
DATEDIFF(month, MIN(order_date), MAX(order_date)) AS order_range_month
FROM gold.fact_sales

-- find the youngest and the oldest customer
SELECT
MIN(birthdate) AS oldest_birthdate,
-- to see the age
DATEDIFF(year, MIN(birthdate), GETDATE()) AS oldest_age,
MAX(birthdate) AS youngest_birthdate,
DATEDIFF(year, MAX(birthdate), GETDATE()) AS youngest_age
FROM gold.dim_customers