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
-- 5. PRODUCT CATEGORY DISCOUNT PERFORMANCE
-- =====================================================
-- Objective:
-- Compare sales and revenue performance across
-- different discount ranges within each category.
--
-- Metrics:
-- 1. Total transactions
-- 2. Total units sold
-- 3. Total revenue
-- 4. Average revenue per transaction
-- 5. Revenue per unit


WITH categorized_sales AS (
    SELECT
        category,

        CASE
            WHEN discount_pct IS NULL THEN 'Unknown'
            WHEN discount_pct = 0 THEN '0% (No discount)'
            WHEN discount_pct BETWEEN 1 AND 5 THEN '1-5%'
            WHEN discount_pct BETWEEN 6 AND 10 THEN '6-10%'
            WHEN discount_pct BETWEEN 11 AND 15 THEN '11-15%'
            WHEN discount_pct BETWEEN 16 AND 20 THEN '16-20%'
            ELSE 'Other'
        END AS discount_range,

        units_sold,
        revenue_usd

    FROM samsung_sales
),

category_discount_analysis AS (
    SELECT
        category,
        discount_range,

        COUNT(*) AS total_transactions,

        SUM(units_sold) AS total_units_sold,

        SUM(revenue_usd) AS total_revenue,

        AVG(revenue_usd) AS average_revenue_per_transaction

    FROM categorized_sales

    GROUP BY category, discount_range
)

SELECT
    category,
    discount_range,
    total_transactions,
    total_units_sold,

    ROUND(total_revenue, 2) AS total_revenue,

    ROUND(
        average_revenue_per_transaction, 2
    ) AS average_revenue_per_transaction,

    ROUND(
        total_revenue / NULLIF(total_units_sold, 0),
        2
    ) AS revenue_per_unit

FROM category_discount_analysis

ORDER BY
    category,
    CASE discount_range
        WHEN '0% (No discount)' THEN 1
        WHEN '1-5%' THEN 2
        WHEN '6-10%' THEN 3
        WHEN '11-15%' THEN 4
        WHEN '16-20%' THEN 5
        ELSE 6
    END;


-- =====================================================
-- 6. RETURN RATE BY DISCOUNT RANGE
-- =====================================================
-- Objective:
-- Investigate whether different discount levels
-- are associated with different product return rates.
--
-- Metrics:
-- 1. Total transactions
-- 2. Returned transactions
-- 3. Exchanged transactions
-- 4. Return rate
-- 5. Average customer rating

WITH discount_returns AS (
    SELECT
        CASE
            WHEN discount_pct IS NULL THEN 'Unknown'
            WHEN discount_pct = 0 THEN '0% (No discount)'
            WHEN discount_pct BETWEEN 1 AND 5 THEN '1-5%'
            WHEN discount_pct BETWEEN 6 AND 10 THEN '6-10%'
            WHEN discount_pct BETWEEN 11 AND 15 THEN '11-15%'
            WHEN discount_pct BETWEEN 16 AND 20 THEN '16-20%'
            ELSE 'Other'
        END AS discount_range,

        COUNT(*) AS total_transactions,

        SUM(
            CASE
                WHEN return_status = 'Returned'
                THEN 1 ELSE 0
            END
        ) AS returned_transactions,

        SUM(
            CASE
                WHEN return_status = 'Exchanged'
                THEN 1 ELSE 0
            END
        ) AS exchanged_transactions,

        COUNT(customer_rating) AS rated_transactions,

        AVG(
            CAST(customer_rating AS REAL)
        ) AS average_rating

    FROM samsung_sales

    GROUP BY discount_range
)

SELECT
    discount_range,
    total_transactions,
    returned_transactions,
    exchanged_transactions,
    rated_transactions,

    ROUND(
        returned_transactions * 100.0 /
        NULLIF(total_transactions, 0),
        2
    ) AS return_rate_percentage,

    ROUND(average_rating, 2) AS average_customer_rating

FROM discount_returns

ORDER BY
    CASE discount_range
        WHEN '0% (No discount)' THEN 1
        WHEN '1-5%' THEN 2
        WHEN '6-10%' THEN 3
        WHEN '11-15%' THEN 4
        WHEN '16-20%' THEN 5
        ELSE 6
    END;


-- =====================================================
-- 7. RETURN RATE BY PRODUCT CATEGORY AND DISCOUNT
-- =====================================================
-- Objective:
-- Investigate whether discount-related return patterns
-- differ across Samsung product categories.
--
-- Metrics:
-- 1. Total transactions
-- 2. Returned transactions
-- 3. Return rate
-- 4. Exchanged transactions
-- 5. Exchange rate

WITH categorized_sales AS (
    SELECT
        category,

        CASE
            WHEN discount_pct IS NULL THEN 'Unknown'
            WHEN discount_pct = 0 THEN '0%'
            WHEN discount_pct BETWEEN 1 AND 5 THEN '1-5%'
            WHEN discount_pct BETWEEN 6 AND 10 THEN '6-10%'
            WHEN discount_pct BETWEEN 11 AND 15 THEN '11-15%'
            WHEN discount_pct BETWEEN 16 AND 20 THEN '16-20%'
            ELSE 'Other'
        END AS discount_range,

        return_status

    FROM samsung_sales
),

category_returns AS (
    SELECT
        category,
        discount_range,

        COUNT(*) AS total_transactions,

        SUM(
            CASE
                WHEN return_status = 'Returned'
                THEN 1 ELSE 0
            END
        ) AS returned_transactions,

        SUM(
            CASE
                WHEN return_status = 'Exchanged'
                THEN 1 ELSE 0
            END
        ) AS exchanged_transactions

    FROM categorized_sales

    GROUP BY category, discount_range
)

SELECT
    category,
    discount_range,
    total_transactions,
    returned_transactions,
    exchanged_transactions,

    ROUND(
        returned_transactions * 100.0 /
        NULLIF(total_transactions, 0),
        2
    ) AS return_rate_percentage,

    ROUND(
        exchanged_transactions * 100.0 /
        NULLIF(total_transactions, 0),
        2
    ) AS exchange_rate_percentage

FROM category_returns

ORDER BY
    category,
    CASE discount_range
        WHEN '0%' THEN 1
        WHEN '1-5%' THEN 2
        WHEN '6-10%' THEN 3
        WHEN '11-15%' THEN 4
        WHEN '16-20%' THEN 5
        ELSE 6
    END;


-- =====================================================
-- 8. GALAXY BUDS RETURN RATE BY PRODUCT AND DISCOUNT
-- =====================================================
-- Objective:
-- Investigate whether return rates differ across
-- Galaxy Buds models and discount levels.
--
-- Metrics:
-- 1. Total transactions
-- 2. Returned transactions
-- 3. Return rate
-- 4. Average customer rating
-- 5. Revenue per unit


WITH buds_sales AS (
    SELECT
        product_name,

        CASE
            WHEN discount_pct IS NULL THEN 'Unknown'
            WHEN discount_pct = 0 THEN '0%'
            WHEN discount_pct BETWEEN 1 AND 5 THEN '1-5%'
            WHEN discount_pct BETWEEN 6 AND 10 THEN '6-10%'
            WHEN discount_pct BETWEEN 11 AND 15 THEN '11-15%'
            WHEN discount_pct BETWEEN 16 AND 20 THEN '16-20%'
            ELSE 'Other'
        END AS discount_range,

        return_status,
        customer_rating,
        units_sold,
        revenue_usd

    FROM samsung_sales

    WHERE category = 'Galaxy Buds'
)

SELECT
    product_name,
    discount_range,

    COUNT(*) AS total_transactions,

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
    ) AS return_rate_percentage,

    COUNT(customer_rating) AS rated_transactions,

    ROUND(
        AVG(CAST(customer_rating AS REAL)),
        2
    ) AS average_customer_rating,

    ROUND(
        SUM(revenue_usd) /
        NULLIF(SUM(units_sold), 0),
        2
    ) AS revenue_per_unit

FROM buds_sales

GROUP BY product_name, discount_range

ORDER BY
    product_name,
    CASE discount_range
        WHEN '0%' THEN 1
        WHEN '1-5%' THEN 2
        WHEN '6-10%' THEN 3
        WHEN '11-15%' THEN 4
        WHEN '16-20%' THEN 5
        ELSE 6
    END;


-- =====================================================
-- 9. GALAXY BUDS 2 PRO DISCOUNT PERFORMANCE
-- =====================================================
-- Objective:
-- Investigate how different discount levels relate to
-- sales volume, revenue and product return rates.
--
-- Metrics:
-- 1. Total transactions
-- 2. Total units sold
-- 3. Average units per transaction
-- 4. Total revenue
-- 5. Revenue per unit
-- 6. Returned transactions
-- 7. Return rate


SELECT
    product_name,

    CASE
        WHEN discount_pct IS NULL THEN 'Unknown'
        WHEN discount_pct = 0 THEN '0%'
        WHEN discount_pct BETWEEN 1 AND 5 THEN '1-5%'
        WHEN discount_pct BETWEEN 6 AND 10 THEN '6-10%'
        WHEN discount_pct BETWEEN 11 AND 15 THEN '11-15%'
        WHEN discount_pct BETWEEN 16 AND 20 THEN '16-20%'
        ELSE 'Other'
    END AS discount_range,

    COUNT(*) AS total_transactions,

    SUM(units_sold) AS total_units_sold,

    ROUND(
        SUM(units_sold) * 1.0 / COUNT(*),
        2
    ) AS average_units_per_transaction,

    ROUND(
        SUM(revenue_usd), 2
    ) AS total_revenue,

    ROUND(
        SUM(revenue_usd) /
        NULLIF(SUM(units_sold), 0),
        2
    ) AS revenue_per_unit,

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

WHERE product_name = 'Samsung Galaxy Buds 2 Pro'

GROUP BY product_name, discount_range

ORDER BY
    CASE discount_range
        WHEN '0%' THEN 1
        WHEN '1-5%' THEN 2
        WHEN '6-10%' THEN 3
        WHEN '11-15%' THEN 4
        WHEN '16-20%' THEN 5
        ELSE 6
    END;


-- =====================================================
-- 10. DISCOUNT PERFORMANCE BY SALES CHANNEL
-- =====================================================
-- Objective:
-- Investigate how discount levels affect sales
-- performance and returns across different channels.
--
-- Metrics:
-- 1. Total transactions
-- 2. Total units sold
-- 3. Total revenue
-- 4. Revenue per unit
-- 5. Returned transactions
-- 6. Return rate


WITH channel_discount AS (
    SELECT
        sales_channel,

        CASE
            WHEN discount_pct IS NULL THEN 'Unknown'
            WHEN discount_pct = 0 THEN '0%'
            WHEN discount_pct BETWEEN 1 AND 5 THEN '1-5%'
            WHEN discount_pct BETWEEN 6 AND 10 THEN '6-10%'
            WHEN discount_pct BETWEEN 11 AND 15 THEN '11-15%'
            WHEN discount_pct BETWEEN 16 AND 20 THEN '16-20%'
            ELSE 'Other'
        END AS discount_range,

        units_sold,
        revenue_usd,
        return_status

    FROM samsung_sales
)

SELECT
    sales_channel,
    discount_range,

    COUNT(*) AS total_transactions,

    SUM(units_sold) AS total_units_sold,

    ROUND(
        SUM(revenue_usd), 2
    ) AS total_revenue,

    ROUND(
        SUM(revenue_usd) /
        NULLIF(SUM(units_sold), 0),
        2
    ) AS revenue_per_unit,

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

FROM channel_discount

GROUP BY sales_channel, discount_range

ORDER BY
    sales_channel,
    CASE discount_range
        WHEN '0%' THEN 1
        WHEN '1-5%' THEN 2
        WHEN '6-10%' THEN 3
        WHEN '11-15%' THEN 4
        WHEN '16-20%' THEN 5
        ELSE 6
    END;


-- =====================================================
-- 11. E-COMMERCE RETURNS BY INDIVIDUAL PRODUCT
-- =====================================================
-- Objective:
-- Identify individual products contributing to
-- E-commerce returns across different discount levels.
--
-- Metrics:
-- 1. Total transactions
-- 2. Returned transactions
-- 3. Return rate
-- 4. Average customer rating
-- 5. Revenue per unit


SELECT
    product_name,

    CASE
        WHEN discount_pct IS NULL THEN 'Unknown'
        WHEN discount_pct = 0 THEN '0%'
        WHEN discount_pct BETWEEN 1 AND 5 THEN '1-5%'
        WHEN discount_pct BETWEEN 6 AND 10 THEN '6-10%'
        WHEN discount_pct BETWEEN 11 AND 15 THEN '11-15%'
        WHEN discount_pct BETWEEN 16 AND 20 THEN '16-20%'
        ELSE 'Other'
    END AS discount_range,

    COUNT(*) AS total_transactions,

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
    ) AS return_rate_percentage,

    COUNT(customer_rating) AS rated_transactions,

    ROUND(
        AVG(CAST(customer_rating AS REAL)),
        2
    ) AS average_customer_rating,

    ROUND(
        SUM(revenue_usd) /
        NULLIF(SUM(units_sold), 0),
        2
    ) AS revenue_per_unit

FROM samsung_sales

WHERE sales_channel = 'E-commerce Platform'

GROUP BY product_name, discount_range

ORDER BY
    product_name,
    CASE discount_range
        WHEN '0%' THEN 1
        WHEN '1-5%' THEN 2
        WHEN '6-10%' THEN 3
        WHEN '11-15%' THEN 4
        WHEN '16-20%' THEN 5
        ELSE 6
    END;


-- =====================================================
-- 12. E-COMMERCE RETURN RATE BY PRODUCT CATEGORY
-- =====================================================
-- Objective:
-- Identify which product categories contribute to
-- E-commerce returns across different discount levels.
--
-- Metrics:
-- 1. Total transactions
-- 2. Returned transactions
-- 3. Exchanged transactions
-- 4. Return rate
-- 5. Exchange rate


WITH category_returns AS (

    SELECT
        category,

        CASE
            WHEN discount_pct IS NULL THEN 'Unknown'
            WHEN discount_pct = 0 THEN '0%'
            WHEN discount_pct BETWEEN 1 AND 5 THEN '1-5%'
            WHEN discount_pct BETWEEN 6 AND 10 THEN '6-10%'
            WHEN discount_pct BETWEEN 11 AND 15 THEN '11-15%'
            WHEN discount_pct BETWEEN 16 AND 20 THEN '16-20%'
            ELSE 'Other'
        END AS discount_range,

        COUNT(*) AS total_transactions,

        SUM(
            CASE
                WHEN return_status = 'Returned'
                THEN 1 ELSE 0
            END
        ) AS returned_transactions,

        SUM(
            CASE
                WHEN return_status = 'Exchanged'
                THEN 1 ELSE 0
            END
        ) AS exchanged_transactions

    FROM samsung_sales

    WHERE sales_channel = 'E-commerce Platform'

    GROUP BY category, discount_range
)

SELECT
    category,
    discount_range,
    total_transactions,
    returned_transactions,
    exchanged_transactions,

    ROUND(
        returned_transactions * 100.0 /
        NULLIF(total_transactions, 0),
        2
    ) AS return_rate_percentage,

    ROUND(
        exchanged_transactions * 100.0 /
        NULLIF(total_transactions, 0),
        2
    ) AS exchange_rate_percentage

FROM category_returns

ORDER BY
    category,
    CASE discount_range
        WHEN '0%' THEN 1
        WHEN '1-5%' THEN 2
        WHEN '6-10%' THEN 3
        WHEN '11-15%' THEN 4
        WHEN '16-20%' THEN 5
        ELSE 6
    END;


-- =====================================================
-- END OF REVENUE AND DISCOUNT ANALYSIS
-- =====================================================