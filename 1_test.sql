WITH annual_revenue AS (
    SELECT 
        TO_CHAR(DATE_TRUNC('year', orderdate), 'YYYY') AS order_year,
        TO_CHAR(DATE_TRUNC('month', orderdate), 'MM') AS order_month,
        p.categoryname,
        SUM(quantity * netprice * exchangerate) AS revenue,
        COUNT(DISTINCT orderkey) AS order_count
    FROM sales s
    LEFT JOIN product p
    ON s.productkey = p.productkey
    GROUP BY 3,1,2
    ORDER BY 3,1,2
)

SELECT 
    *,
    LAG(revenue) OVER(PARTITION BY categoryname, order_month ORDER BY categoryname, order_month, order_year) 
FROM annual_revenue

