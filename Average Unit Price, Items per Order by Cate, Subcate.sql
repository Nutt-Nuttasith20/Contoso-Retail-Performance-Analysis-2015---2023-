-- AUP (Average Unit Price), Average Units per Order by category
SELECT
    EXTRACT(YEAR FROM orderdate) AS order_year,
    SUM(quantity * netprice * exchangerate) AS revenue,
    SUM(quantity) AS quantity,
    SUM(quantity * netprice * exchangerate) / SUM(quantity) AS "AUP",
    1.0 * SUM(quantity) / COUNT(DISTINCT orderkey) AS items_per_order
FROM sales
GROUP BY EXTRACT(YEAR FROM orderdate)

-- by subcategory
SELECT
    EXTRACT(YEAR FROM orderdate) AS order_year,
    categoryname,
    subcategoryname,
    SUM(quantity * netprice * exchangerate) AS revenue,
    SUM(quantity) AS quantity,
    SUM(quantity * netprice * exchangerate) / SUM(quantity) AS "AUP",
    1.0 * SUM(quantity) / COUNT(DISTINCT orderkey) AS items_per_order
FROM sales s
JOIN product p
ON s.productkey = p.productkey
GROUP BY EXTRACT(YEAR FROM orderdate), 2,3
ORDER BY 1,2,3
