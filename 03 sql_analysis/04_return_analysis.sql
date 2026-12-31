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