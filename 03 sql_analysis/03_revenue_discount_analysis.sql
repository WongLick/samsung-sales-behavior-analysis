/*
=========================================================
PROJECT: Samsung Sales Behaviour Analysis
FILE: 03_revenue_discount_analysis.sql
DATABASE: SQLite
TABLE: samsung_sales

BUSINESS OBJECTIVE:
Investigate the relationship between discounts,
sales volume and revenue performance.

KEY METRICS:
1. Discount percentage
2. Total units sold
3. Total revenue
4. Revenue contribution
5. Revenue per unit
6. Return rate

BUSINESS QUESTIONS:
- How are discounts distributed?
- Which discount ranges generate the most revenue?
- Are higher discounts associated with higher sales volume?
- Do discount levels differ across product categories?
=========================================================
*/


-- =====================================================
-- 1. INVESTIGATE DISCOUNT PERCENTAGES
-- =====================================================

SELECT
    discount_pct,
    COUNT(*) AS total_transactions,
    SUM(units_sold) AS total_units_sold,
    ROUND(SUM(revenue_usd), 2) AS total_revenue

FROM samsung_sales

GROUP BY discount_pct

ORDER BY discount_pct;


-- =====================================================
-- 2. REVENUE PERFORMANCE BY DISCOUNT RANGE
-- =====================================================

WITH discount_analysis AS (
    SELECT
        CASE
            WHEN discount_pct IS NULL
                THEN 'Unknown'

            WHEN discount_pct = 0
                THEN 'No discount'

            WHEN discount_pct BETWEEN 1 AND 10
                THEN '1-10%'

            WHEN discount_pct BETWEEN 11 AND 20
                THEN '11-20%'

            WHEN discount_pct > 20
                THEN 'Above 20%'

            ELSE 'Invalid / Negative'
        END AS discount_range,

        COUNT(*) AS total_transactions,
        SUM(units_sold) AS total_units_sold,
        SUM(revenue_usd) AS total_revenue,
        AVG(discount_pct) AS average_discount

    FROM samsung_sales

    GROUP BY discount_range
)

SELECT
    discount_range,
    total_transactions,
    total_units_sold,

    ROUND(total_revenue, 2) AS total_revenue,

    ROUND(average_discount, 2) AS average_discount,

    ROUND(
        total_revenue * 100.0 /
        NULLIF(SUM(total_revenue) OVER (), 0),
        2
    ) AS revenue_contribution_percentage,

    ROUND(
        total_revenue /
        NULLIF(total_units_sold, 0),
        2
    ) AS revenue_per_unit

FROM discount_analysis

ORDER BY
    CASE discount_range
        WHEN 'No discount' THEN 1
        WHEN '1-10%' THEN 2
        WHEN '11-20%' THEN 3
        WHEN 'Above 20%' THEN 4
        WHEN 'Unknown' THEN 5
        ELSE 6
    END;


-- =====================================================
-- 3. DISCOUNT PERFORMANCE BY PRODUCT CATEGORY
-- =====================================================

SELECT
    category,

    CASE
        WHEN discount_pct IS NULL
            THEN 'Unknown'
        WHEN discount_pct = 0
            THEN 'No discount'
        WHEN discount_pct BETWEEN 1 AND 10
            THEN '1-10%'
        WHEN discount_pct BETWEEN 11 AND 20
            THEN '11-20%'
        WHEN discount_pct > 20
            THEN 'Above 20%'
        ELSE 'Invalid / Negative'
    END AS discount_range,

    COUNT(*) AS total_transactions,

    SUM(units_sold) AS total_units_sold,

    ROUND(SUM(revenue_usd), 2) AS total_revenue,

    ROUND(AVG(discount_pct), 2) AS average_discount,

    SUM(
        CASE
            WHEN return_status = 'Returned'
            THEN 1 ELSE 0
        END
    ) AS returned_transactions,

    ROUND(
        SUM(
            CASE
                WHEN return_status = 'Returned'
                THEN 1 ELSE 0
            END
        ) * 100.0 / COUNT(*),
        2
    ) AS return_rate_percentage

FROM samsung_sales

GROUP BY category, discount_range

ORDER BY category, discount_range;


-- =====================================================
-- 4. DISCOUNTED PRICE VALIDATION
-- =====================================================
-- ASSUMPTION:
-- unit_price_usd is the original unit price.
-- discounted_price_usd is the price after discount.
--
-- Expected discounted price =
-- original price * (1 - discount percentage / 100)
--
-- INVESTIGATION QUERY:
-- Review discrepancies rather than automatically
-- modifying any records.

SELECT
    sale_id,
    unit_price_usd,
    discount_pct,
    discounted_price_usd,

    ROUND(
        unit_price_usd * (1 - discount_pct / 100.0),
        2
    ) AS expected_discounted_price

FROM samsung_sales

WHERE unit_price_usd IS NOT NULL
  AND discount_pct IS NOT NULL
  AND discounted_price_usd IS NOT NULL

  AND ABS(
      discounted_price_usd -
      (unit_price_usd * (1 - discount_pct / 100.0))
  ) > 0.01;


-- =====================================================
-- END OF REVENUE AND DISCOUNT ANALYSIS
-- =====================================================