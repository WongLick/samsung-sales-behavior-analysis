/*
=========================================================
PROJECT: Samsung Sales Behaviour Analysis
FILE: 02_product_category_analysis.sql
DATABASE: SQLite
TABLE: samsung_sales

BUSINESS OBJECTIVE:
Analyse product category performance across different
markets, with particular focus on Greece and UAE.

KEY METRICS:
1. Total revenue
2. Total units sold
3. Revenue contribution percentage
4. Revenue per unit

BUSINESS QUESTIONS:
- Which product categories generate the most revenue?
- Which categories contribute most to each country's sales?
- How do smartphone and Smart TV performances compare?
- Do product category performances differ between markets?
=========================================================
*/


-- =====================================================
-- 1. PRODUCT CATEGORY PERFORMANCE: GREECE VS UAE
-- =====================================================

WITH country_category AS (
    SELECT
        country,
        category,
        SUM(units_sold) AS total_units,
        SUM(revenue_usd) AS total_revenue

    FROM samsung_sales

    WHERE country IN ('Greece', 'UAE')

    GROUP BY country, category
)

SELECT
    country,
    category,
    total_units,
    ROUND(total_revenue, 2) AS total_revenue,

    ROUND(
        total_revenue * 100.0 /
        NULLIF(
            SUM(total_revenue) OVER (PARTITION BY country),
            0
        ),
        2
    ) AS revenue_contribution_percentage

FROM country_category

ORDER BY category, country;


-- =====================================================
-- 2. SMARTPHONE VS SMART TV REVENUE CONTRIBUTION
-- =====================================================
-- Smartphone categories:
-- Galaxy A, Galaxy M, Galaxy S and Galaxy Z.
--
-- IMPORTANT:
-- Revenue contribution is calculated against total
-- country revenue, including all other categories.

WITH country_totals AS (
    SELECT
        country,
        SUM(revenue_usd) AS country_revenue

    FROM samsung_sales

    WHERE country IN ('Greece', 'UAE')

    GROUP BY country
),

product_group_sales AS (
    SELECT
        country,

        CASE
            WHEN category IN (
                'Galaxy A',
                'Galaxy M',
                'Galaxy S',
                'Galaxy Z'
            )
            THEN 'Smartphones'

            WHEN category = 'Smart TV'
            THEN 'Smart TV'
        END AS product_group,

        SUM(units_sold) AS total_units,
        SUM(revenue_usd) AS total_revenue

    FROM samsung_sales

    WHERE country IN ('Greece', 'UAE')
      AND category IN (
          'Galaxy A',
          'Galaxy M',
          'Galaxy S',
          'Galaxy Z',
          'Smart TV'
      )

    GROUP BY
        country,
        CASE
            WHEN category IN (
                'Galaxy A',
                'Galaxy M',
                'Galaxy S',
                'Galaxy Z'
            )
            THEN 'Smartphones'

            WHEN category = 'Smart TV'
            THEN 'Smart TV'
        END
)

SELECT
    p.country,
    p.product_group,
    p.total_units,

    ROUND(p.total_revenue, 2) AS total_revenue,

    ROUND(
        p.total_revenue * 100.0 /
        NULLIF(c.country_revenue, 0),
        2
    ) AS revenue_contribution_percentage

FROM product_group_sales p

JOIN country_totals c
    ON p.country = c.country

ORDER BY p.country, p.product_group;


-- =====================================================
-- 3. REVENUE PER UNIT: SMARTPHONES AND SMART TVs
-- =====================================================
-- Investigate how much revenue is generated per unit.
--
-- NOTE:
-- Revenue per unit is not necessarily the actual
-- selling price or profit per unit.

SELECT
    country,
    category,

    SUM(units_sold) AS total_units,

    ROUND(SUM(revenue_usd), 2) AS total_revenue,

    ROUND(
        SUM(revenue_usd) /
        NULLIF(SUM(units_sold), 0),
        2
    ) AS revenue_per_unit

FROM samsung_sales

WHERE country IN ('Greece', 'UAE')
  AND category IN (
      'Galaxy A',
      'Galaxy M',
      'Galaxy S',
      'Galaxy Z',
      'Smart TV'
  )

GROUP BY country, category

ORDER BY category, country;


-- =====================================================
-- END OF PRODUCT CATEGORY ANALYSIS
-- =====================================================