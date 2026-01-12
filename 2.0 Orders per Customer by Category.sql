WITH first_purchase AS (
    SELECT
        customerkey,
        MIN(EXTRACT(YEAR FROM orderdate)) OVER(PARTITION BY customerkey) AS first_purchase_year
    FROM sales
),
customer_status_cte AS (
    SELECT
        s.*,
        EXTRACT(YEAR FROM orderdate) AS order_year,
        first_purchase_year,
        CASE
            WHEN first_purchase_year = EXTRACT(YEAR FROM orderdate) THEN 'new customers'
            WHEN first_purchase_year < EXTRACT(YEAR FROM orderdate) THEN 'returning customers'
            ELSE 'unknown'
        END AS customer_status
    FROM sales s
    JOIN first_purchase fp
    ON s.customerkey = fp.customerkey
    ORDER BY s.customerkey, order_year
)

SELECT
    order_year,
    customer_status,
    1.0 * COUNT(DISTINCT orderkey) / COUNT(DISTINCT customerkey) AS orders_per_customer
FROM customer_status_cte
GROUP BY order_year, customer_status
ORDER BY order_year, customer_status

/* orders/customer by year

SELECT
    EXTRACT(YEAR FROM orderdate) AS order_year,
    1.0 * COUNT(DISTINCT orderkey) / COUNT(DISTINCT customerkey) AS orders_per_customer
from sales
GROUP by 1
ORDER by 1
*/