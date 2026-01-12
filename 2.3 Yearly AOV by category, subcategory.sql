SELECT
    EXTRACT(YEAR FROM orderdate) AS order_year,
    categoryname,
    --subcategoryname,
    SUM(netprice * quantity * exchangerate) AS revenue,
    SUM(netprice * quantity * exchangerate) / COUNT(DISTINCT orderkey) AS "AOV"
FROM sales s
JOIN product p 
ON s.productkey = p.productkey
GROUP BY 1,2
ORDER BY 1,2
/*
GROUP BY 1,2,3
ORDER BY 2,3,1;
*/
