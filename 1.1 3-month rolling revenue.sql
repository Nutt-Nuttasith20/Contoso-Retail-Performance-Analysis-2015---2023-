WITH annual_revenue AS (
    SELECT 
        TO_CHAR(DATE_TRUNC('month', orderdate), 'YYYY-MM') AS order_month,
        SUM(quantity * netprice * exchangerate) AS revenue,
        COUNT(DISTINCT orderkey) AS order_count
    FROM sales
    GROUP BY 1
),
yoy AS (
    SELECT
        *,
        100.0 * (revenue - LAG(revenue) OVER (ORDER BY order_month))
        / NULLIF(LAG(revenue) OVER (ORDER BY order_month), 0) AS yoy_revenue,
        100.0 * (order_count - LAG(order_count) OVER (ORDER BY order_month))
        / NULLIF(LAG(order_count) OVER (ORDER BY order_month), 0) AS yoy_order_count
    FROM annual_revenue
)

SELECT 
    order_month,
    revenue,
    order_count,
    revenue / order_count AS AOV,  --Add
    yoy_revenue,
    yoy_order_count,
    SUM(revenue) OVER (
        ORDER BY order_month
        ROWS BETWEEN 11 PRECEDING AND CURRENT ROW) AS rolling_revenue
FROM yoy
ORDER BY order_month;

--1. I did a rolling revenue, it's smoother but, what insight of that did. I dont think it's no point to do it, unless just want to do a chart