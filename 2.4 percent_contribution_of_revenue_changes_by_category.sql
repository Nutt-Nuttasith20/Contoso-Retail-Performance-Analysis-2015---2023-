WITH category_yearly AS (
    SELECT 
        EXTRACT(YEAR FROM orderdate) AS order_year,
        p.categoryname AS category,
        SUM(quantity * netprice * exchangerate) AS revenue
    FROM sales s
    JOIN product p ON s.productkey = p.productkey
    GROUP BY 1,2
),
category_yoy AS (
    SELECT
        *,
        revenue - LAG(revenue) OVER(PARTITION BY category ORDER BY order_year) AS category_change
    FROM category_yearly
),
company_yoy AS (
    SELECT
        order_year,
        SUM(revenue) - LAG(SUM(revenue)) OVER(ORDER BY order_year) AS company_change
    FROM category_yearly
    GROUP BY order_year
)

SELECT
    c.order_year,
    c.category,
    c.category_change,
    100.0 * c.category_change / cc.company_change AS pct_of_total_change
FROM category_yoy c
JOIN company_yoy cc
ON c.order_year = cc.order_year
ORDER BY c.order_year, c.category;


/* MY CODE

WITH category_yearly  AS (
    SELECT 
        EXTRACT(YEAR FROM orderdate) AS order_year,
        p.categoryname AS category,
        SUM(quantity * netprice * exchangerate) AS revenue,
        COUNT(DISTINCT orderkey) AS order_count,
        SUM(quantity * netprice * exchangerate) / COUNT(DISTINCT orderkey) AS aov
    FROM sales s
    JOIN product p
    ON s.productkey = p.productkey
    GROUP BY 1,2
    ORDER BY 1,2
),
category_revenue_changes AS (
    SELECT 
        *,
        revenue - LAG(revenue) OVER(PARTITION BY category ORDER BY order_year) AS revenue_change,
        SUM(revenue) OVER(PARTITION BY order_year) AS annual_revenue
    FROM category_yearly
)

SELECT
    order_year,
    category,
    revenue,
    revenue_change,
    100.0 * revenue_change / NULLIF((annual_revenue - LAG(annual_revenue) OVER(PARTITION BY category ORDER BY order_year)),0) AS "% of total change"
FROM category_revenue_changes
ORDER BY order_year, category
*/