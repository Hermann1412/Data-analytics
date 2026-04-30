-- Exploring Dimension
-- Explore All categories "The major Divisions"
SELECT DISTINCT category FROM gold.dim_products

SELECT DISTINCT category, subcategory FROM gold.dim_products

SELECT DISTINCT category, subcategory, product_name FROM gold.dim_products
ORDER BY 1, 2, 3
