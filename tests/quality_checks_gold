/*
===============================================================================
Gold Layer Data Quality Checks
===============================================================================
Script Purpose:
    Runs data validation checks across the Gold layer to verify data accuracy,
    consistency, and structural integrity. Checks focus on:
    - Confirming surrogate keys are unique across dimension tables.
    - Verifying foreign-key relationships between fact and dimension tables.
    - Ensuring star schema joins and analytical relationships behave as expected.

Usage Notes:
    - Review and address any mismatches or anomalies surfaced by these checks.
===============================================================================
*/
-- ====================================================================
-- Checking 'gold.dim_customers'
-- ====================================================================
-- Check for Uniqueness of Customer Key in gold.dim_customers
-- Expectation: No results
SELECT
    customer_key,
    COUNT(*) AS duplicate_count
FROM gold.dim_customers
GROUP BY customer_key
HAVING COUNT(*) > 1;

-- ====================================================================
-- Checking 'gold.dim_products'
-- ====================================================================
-- Check for Uniqueness of Product Key in gold.dim_products
-- Expectation: No results
SELECT
    product_key,
    COUNT(*) AS duplicate_count
FROM gold.dim_products
GROUP BY product_key
HAVING COUNT(*) > 1;

-- ====================================================================
-- Checking 'gold.fact_sales'
-- ====================================================================
-- Check the data model connectivity between fact and dimensions
SELECT *
FROM gold.fact_sales f
LEFT JOIN gold.dim_customers c
ON c.customer_key = f.customer_key
LEFT JOIN gold.dim_products p
ON p.product_key = f.product_key
WHERE p.product_key IS NULL OR c.customer_key IS NULL
