-- =====================================================
-- PROJECT: Samsung Sales Behaviour Analysis
-- FILE: 04_return_analysis.sql
--
-- 1. OVERALL RETURN STATUS DISTRIBUTION
-- =====================================================

SELECT
    return_status,

    COUNT(*) AS total_transactions,

    ROUND(
        COUNT(*) * 100.0 /
        (SELECT COUNT(*) FROM samsung_sales),
        2
    ) AS percentage_of_transactions,

    SUM(units_sold) AS total_units_sold,

    ROUND(
        SUM(revenue_usd), 2
    ) AS total_revenue

FROM samsung_sales

GROUP BY return_status

ORDER BY total_transactions DESC;


-- =====================================================
-- 2. RETURN RATE BY PRODUCT CATEGORY
-- =====================================================
-- Objective:
-- Identify product categories with higher return
-- and exchange rates.
--
-- Metrics:
-- 1. Total transactions
-- 2. Returned transactions
-- 3. Exchanged transactions
-- 4. Return rate
-- 5. Exchange rate

SELECT
    category,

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

    ROUND(
        SUM(
            CASE
                WHEN return_status = 'Returned'
                THEN 1 ELSE 0
            END
        ) * 100.0 / COUNT(*),
        2
    ) AS return_rate_percentage,

    ROUND(
        SUM(
            CASE
                WHEN return_status = 'Exchanged'
                THEN 1 ELSE 0
            END
        ) * 100.0 / COUNT(*),
        2
    ) AS exchange_rate_percentage

FROM samsung_sales

GROUP BY category

ORDER BY return_rate_percentage DESC;


-- =====================================================
-- 3. RETURN RATE BY INDIVIDUAL PRODUCT
-- =====================================================
-- Objective:
-- Identify individual Samsung products with higher
-- return and exchange rates.
--
-- Metrics:
-- 1. Total transactions
-- 2. Returned transactions
-- 3. Exchanged transactions
-- 4. Return rate
-- 5. Exchange rate
-- 6. Average customer rating


SELECT
    category,
    product_name,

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

    ROUND(
        SUM(
            CASE
                WHEN return_status = 'Returned'
                THEN 1 ELSE 0
            END
        ) * 100.0 / COUNT(*),
        2
    ) AS return_rate_percentage,

    ROUND(
        SUM(
            CASE
                WHEN return_status = 'Exchanged'
                THEN 1 ELSE 0
            END
        ) * 100.0 / COUNT(*),
        2
    ) AS exchange_rate_percentage,

    COUNT(customer_rating) AS rated_transactions,

    ROUND(
        AVG(CAST(customer_rating AS REAL)),
        2
    ) AS average_customer_rating

FROM samsung_sales

GROUP BY category, product_name

ORDER BY
    return_rate_percentage DESC,
    total_transactions DESC;


-- =====================================================
-- 4. RETURN PERFORMANCE BY SALES CHANNEL
-- =====================================================
-- Objective:
-- Identify which sales channels have higher
-- product return rates.

SELECT
    sales_channel,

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

    ROUND(
        SUM(
            CASE
                WHEN return_status = 'Returned'
                THEN 1 ELSE 0
            END
        ) * 100.0 / COUNT(*),
        2
    ) AS return_rate_percentage,

    ROUND(
        AVG(CAST(customer_rating AS REAL)),
        2
    ) AS average_customer_rating

FROM samsung_sales

GROUP BY sales_channel

ORDER BY return_rate_percentage DESC;


-- =====================================================
-- 5. RETURN RATE BY SALES CHANNEL AND CATEGORY
-- =====================================================
-- Objective:
-- Compare return performance across sales channels
-- while controlling for product category.

SELECT
    sales_channel,
    category,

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

    ROUND(
        SUM(
            CASE
                WHEN return_status = 'Returned'
                THEN 1 ELSE 0
            END
        ) * 100.0 / COUNT(*),
        2
    ) AS return_rate_percentage,

    ROUND(
        AVG(CAST(customer_rating AS REAL)),
        2
    ) AS average_customer_rating

FROM samsung_sales

GROUP BY sales_channel, category

ORDER BY
    category,
    return_rate_percentage DESC;


-- =====================================================
-- END OF SECTION 5
-- =====================================================