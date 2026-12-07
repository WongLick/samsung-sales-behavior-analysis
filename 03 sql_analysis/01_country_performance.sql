/*
=========================================================
PROJECT: Samsung Sales Behaviour Analysis
FILE: 01_country_performance.sql
DATABASE: SQLite
TABLE: samsung_sales

BUSINESS OBJECTIVE:
Evaluate sales performance across different countries.

KEY METRICS:
1. Total revenue
2. Total units sold
3. Average customer rating

BUSINESS QUESTIONS:
- Which countries generate the highest revenue?
- Which countries sell the most units?
- Do higher-revenue countries also have higher
  customer ratings?
=========================================================
*/


-- =====================================================
-- 1. COUNTRY SALES PERFORMANCE
-- =====================================================

SELECT
    country,

    ROUND(SUM(revenue_usd), 2) AS total_revenue,

    SUM(units_sold) AS total_units_sold,

    ROUND(
        AVG(CAST(customer_rating AS REAL)), 2
    ) AS average_customer_rating

FROM samsung_sales

GROUP BY country

ORDER BY total_revenue DESC;


-- =====================================================
-- 2. COUNTRY REVENUE PER UNIT
-- =====================================================
-- Investigate average revenue generated per unit sold.
--
-- NOTE:
-- Revenue per unit is not necessarily the actual
-- selling price because returns, product mix and
-- adjustments may affect the calculation.

SELECT
    country,

    ROUND(SUM(revenue_usd), 2) AS total_revenue,

    SUM(units_sold) AS total_units_sold,

    ROUND(
        SUM(revenue_usd) / NULLIF(SUM(units_sold), 0),
        2
    ) AS revenue_per_unit

FROM samsung_sales

GROUP BY country

ORDER BY revenue_per_unit DESC;


-- =====================================================
-- END OF COUNTRY PERFORMANCE ANALYSIS
-- =====================================================