WITH first_purchase AS (
    SELECT
        customerkey,
        MIN(EXTRACT(YEAR FROM orderdate)) AS first_purchase_year
    FROM sales
    GROUP BY 1
)

SELECT
    EXTRACT(YEAR FROM s.orderdate) AS order_year,
    categoryname,
    subcategoryname,
    COUNT(DISTINCT CASE WHEN fp.first_purchase_year = EXTRACT(YEAR FROM s.orderdate) THEN s.customerkey END) AS new_customers,
    COUNT(DISTINCT CASE WHEN fp.first_purchase_year < EXTRACT(YEAR FROM s.orderdate) THEN s.customerkey END) AS returning_customers
FROM sales s
JOIN first_purchase fp
ON s.customerkey = fp.customerkey
JOIN product p
ON s.productkey = p.productkey
GROUP BY 1,2,3
ORDER BY 1,2,3;


--AOV
SELECT
    EXTRACT(YEAR FROM orderdate) AS order_year,
    SUM(quantity * netprice * exchangerate) / COUNT(DISTINCT customerkey) AS revenue_per_customer
FROM sales
GROUP BY 1
ORDER BY 1;


--Orders per Customer
SELECT
    EXTRACT(YEAR FROM orderdate) AS order_year,
    1.0 * COUNT(DISTINCT orderkey) / COUNT(DISTINCT customerkey) AS orders_per_customer
FROM sales
GROUP BY 1
ORDER BY 1;


--Yearly revenue (dropped 35.5%)
SELECT
    EXTRACT(YEAR FROM orderdate) AS order_year,
    SUM(quantity * netprice * exchangerate)
FROM sales
GROUP BY 1
ORDER BY 1

