WITH first_purchase AS (
    SELECT
        customerkey,
        MIN(EXTRACT(YEAR FROM orderdate)) AS first_purchase_year
    FROM sales
    GROUP BY 1
),
customer_segmentation AS (
    SELECT
        s.customerkey,
        s.orderkey,
        EXTRACT(YEAR FROM orderdate) AS order_year,
        netprice,
        quantity,
        exchangerate,
        first_purchase_year,
        CASE
            WHEN EXTRACT(YEAR FROM orderdate) > first_purchase_year THEN 'returning customers'
            ELSE 'new customers'
        END AS customer_segment
    FROM sales s
    JOIN first_purchase fp
    ON s.customerkey = fp.customerkey
    ORDER BY 1,2
)

SELECT
    order_year,
    customer_segment,
    SUM(netprice * quantity * exchangerate) AS revenue,
    SUM(netprice * quantity * exchangerate) / COUNT(DISTINCT customerkey) AS revenue_per_customer,
    SUM(netprice * quantity * exchangerate) / COUNT(DISTINCT orderkey) AS "revenue_per_order(AOV)"
FROM customer_segmentation
GROUP BY order_year,2
ORDER BY order_year,2

