/*
=========================================================
PROJECT: Samsung Sales Behaviour Analysis
FILE: data_quality_checks.sql
DATABASE: SQLite
TABLE: samsung_sales

PURPOSE:
Perform initial data quality checks to assess the
completeness, consistency and reliability of the dataset.
=========================================================
*/


-- =====================================================
-- 1. INSPECT TABLE STRUCTURE
-- =====================================================

PRAGMA table_info(samsung_sales);


-- =====================================================
-- 2. CHECK TOTAL NUMBER OF RECORDS
-- =====================================================

SELECT
    COUNT(*) AS total_records
FROM samsung_sales;


-- =====================================================
-- 3. CHECK FOR DUPLICATE SALE IDs
-- =====================================================

SELECT
    sale_id,
    COUNT(*) AS occurrences
FROM samsung_sales
GROUP BY sale_id
HAVING COUNT(*) > 1;


-- =====================================================
-- 4. CHECK FOR MISSING SALE IDs
-- =====================================================

SELECT
    COUNT(*) AS missing_sale_ids
FROM samsung_sales
WHERE sale_id IS NULL;


-- =====================================================
-- 5. CHECK FOR MISSING VALUES IN IMPORTANT COLUMNS
-- =====================================================

SELECT
    SUM(
        CASE WHEN sale_date IS NULL
                  OR TRIM(sale_date) = ''
             THEN 1 ELSE 0 END
    ) AS missing_sale_date,

    SUM(
        CASE WHEN country IS NULL
                  OR TRIM(country) = ''
             THEN 1 ELSE 0 END
    ) AS missing_country,

    SUM(
        CASE WHEN product_name IS NULL
                  OR TRIM(product_name) = ''
             THEN 1 ELSE 0 END
    ) AS missing_product,

    SUM(
        CASE WHEN revenue_usd IS NULL
             THEN 1 ELSE 0 END
    ) AS missing_revenue,

    SUM(
        CASE WHEN units_sold IS NULL
             THEN 1 ELSE 0 END
    ) AS missing_units,

    SUM(
        CASE WHEN customer_rating IS NULL
                  OR TRIM(customer_rating) = ''
             THEN 1 ELSE 0 END
    ) AS missing_customer_rating

FROM samsung_sales;


-- =====================================================
-- 6. INVESTIGATE CUSTOMER RATING VALUES
-- =====================================================

SELECT
    customer_rating,
    COUNT(*) AS total_records
FROM samsung_sales
GROUP BY customer_rating
ORDER BY CAST(customer_rating AS REAL);


-- =====================================================
-- 7. CHECK REVENUE CALCULATION CONSISTENCY
-- =====================================================
-- ASSUMPTION:
-- discounted_price_usd represents the discounted
-- selling price per unit.
--
-- Expected revenue = discounted price x units sold.
--
-- VERIFY THIS ASSUMPTION AGAINST THE DATASET
-- DEFINITION BEFORE INTERPRETING THE RESULTS.
--
-- INVESTIGATION QUERY - RESULTS NOT YET VALIDATED.

SELECT
    sale_id,
    discounted_price_usd,
    units_sold,
    revenue_usd,
    ROUND(
        discounted_price_usd * units_sold, 2
    ) AS expected_revenue_usd

FROM samsung_sales

WHERE discounted_price_usd IS NOT NULL
  AND units_sold IS NOT NULL
  AND revenue_usd IS NOT NULL
  AND ABS(
      revenue_usd - (discounted_price_usd * units_sold)
  ) > 0.01;


-- =====================================================
-- END OF DATA QUALITY CHECKS
-- =====================================================