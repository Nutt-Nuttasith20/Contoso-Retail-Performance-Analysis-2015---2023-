--YoY change by category
WITH category_yearly  AS (
    SELECT 
        EXTRACT(YEAR FROM orderdate) AS order_year,
        p.categoryname,
        SUM(quantity * netprice * exchangerate) AS revenue,
        COUNT(DISTINCT orderkey) AS order_count,
        SUM(quantity * netprice * exchangerate) / COUNT(DISTINCT orderkey) AS aov
    FROM sales s
    LEFT JOIN product p
    ON s.productkey = p.productkey
    GROUP BY 2,1
    ORDER BY 2,1
)

SELECT 
    *,
    100 * (revenue - LAG(revenue) OVER(PARTITION BY categoryname ORDER BY order_year))
    / NULLIF(LAG(revenue) OVER(PARTITION BY categoryname ORDER BY order_year),0) 
    AS yoy_revenue,
    100 * (aov - LAG(aov) OVER(PARTITION BY categoryname ORDER BY order_year)) 
    / NULLIF(LAG(aov) OVER(PARTITION BY categoryname ORDER BY order_year),0)
    AS yoy_aov
FROM category_yearly;




--YoY change by subcategory
WITH subcategory_yearly AS (
    SELECT
        EXTRACT(YEAR FROM orderdate) AS order_year,
        p.categoryname,
        p.subcategoryname,
        SUM(quantity * netprice * exchangerate) AS revenue,
        COUNT(DISTINCT orderkey) AS order_count,
        SUM(quantity * netprice * exchangerate) / COUNT(DISTINCT orderkey) AS aov
    FROM sales s
    JOIN product p ON s.productkey = p.productkey
    GROUP BY 1, 2, 3
)
SELECT
    *,
    100.0 * (revenue - LAG(revenue) OVER (PARTITION BY categoryname, subcategoryname ORDER BY order_year)) 
    / NULLIF(LAG(revenue) OVER (PARTITION BY categoryname, subcategoryname ORDER BY order_year), 0) 
    AS yoy_revenue,
    100 * (aov - LAG(aov) OVER(PARTITION BY categoryname, subcategoryname ORDER BY order_year)) 
    / NULLIF(LAG(aov) OVER(PARTITION BY categoryname, subcategoryname ORDER BY order_year),0)
    AS yoy_aov
FROM subcategory_yearly
ORDER BY categoryname, subcategoryname, order_year;

