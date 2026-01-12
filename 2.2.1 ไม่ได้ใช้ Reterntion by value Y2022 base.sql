WITH customer_revenue_2022 AS (
    SELECT
        customerkey,
        SUM(quantity * netprice * exchangerate) AS revenue_2022
    FROM sales
    WHERE EXTRACT(YEAR FROM orderdate) = 2022
    GROUP BY customerkey
)
, segmented_customers AS (
    SELECT
        customerkey,
        revenue_2022,
        NTILE(10) OVER (ORDER BY revenue_2022 DESC) AS decile
    FROM customer_revenue_2022
)
, value_segment AS (
    SELECT
        customerkey,
        revenue_2022,
        CASE
            WHEN decile <= 2 THEN 'High Value'
            WHEN decile <= 5 THEN 'Mid Value'
            ELSE 'Low Value'
        END AS value_segment
    FROM segmented_customers
)
SELECT
    EXTRACT(YEAR FROM s.orderdate) AS order_year,
    v.value_segment,
    COUNT(DISTINCT s.customerkey) AS customers,
    SUM(s.quantity * s.netprice * s.exchangerate) AS revenue,
    SUM(s.quantity * s.netprice * s.exchangerate)
        / COUNT(DISTINCT s.orderkey) AS revenue_per_order,
    SUM(s.quantity * s.netprice * s.exchangerate)
        / COUNT(DISTINCT s.customerkey) AS revenue_per_customer
FROM sales s
JOIN value_segment v
    ON s.customerkey = v.customerkey
WHERE EXTRACT(YEAR FROM s.orderdate) IN (2022, 2023)
GROUP BY 1,2
ORDER BY 1,2;


