-- Yearly Revenue group by Online/Offline & New/Returning

WITH first_purchase AS (
    SELECT
        customerkey,
        MIN(EXTRACT(YEAR FROM orderdate)) AS first_purchase_year
    FROM sales
    GROUP BY 1
),
customer_segment AS (
    SELECT
        EXTRACT(YEAR FROM s.orderdate) AS order_year,
        s.orderkey,
        CASE
            WHEN fp.first_purchase_year = EXTRACT(YEAR FROM s.orderdate) THEN 'new customers'
            WHEN fp.first_purchase_year < EXTRACT(YEAR FROM s.orderdate) THEN 'returning customers'
        END AS customer_segmentation
    FROM sales s
    JOIN first_purchase fp
    ON s.customerkey = fp.customerkey
    GROUP BY 1, 2, 3
)

SELECT
    EXTRACT(YEAR FROM s.orderdate) AS order_year,
    cs.customer_segmentation,
    CASE
        WHEN st.countryname = 'Online' THEN 'online'
        ELSE 'offline'
    END AS sales_channel,
    st.countryname AS country,
    SUM(s.quantity * s.netprice * s.exchangerate) AS revenue
FROM sales s
JOIN customer_segment cs
    ON s.orderkey = cs.orderkey
JOIN store st
    ON s.storekey = st.storekey
GROUP BY 1, 2, 3, 4
ORDER BY 1, 2, 3;
