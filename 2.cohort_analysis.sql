WITH yearly_cohort AS (
    SELECT DISTINCT
        customerkey, 
        EXTRACT(YEAR FROM min(orderdate)) AS cohort_year
    FROM sales
    GROUP BY customerkey
    ORDER BY customerkey
)

SELECT
    cohort_year,
    EXTRACT(YEAR FROM orderdate) AS purchase_year,
    SUM(s.quantity * s.netprice * s.exchangerate) AS revenue
FROM sales s 
LEFT JOIN yearly_cohort y ON s.customerkey = y.customerkey
GROUP BY y.cohort_year, purchase_year
ORDER BY y.cohort_year, purchase_year
