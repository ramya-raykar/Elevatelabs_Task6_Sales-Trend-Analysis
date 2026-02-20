SELECT * FROM online_retail LIMIT 5;
   
-- Monthly Revenue + Order Volume
SELECT 
    strftime('%Y', substr(c6, 7, 4) || '-' || substr(c6, 4, 2) || '-' || substr(c6, 1, 2)) AS year,
    strftime('%m', substr(c6, 7, 4) || '-' || substr(c6, 4, 2) || '-' || substr(c6, 1, 2)) AS month,
    SUM(c5 * c7) AS total_revenue,
    COUNT(DISTINCT c2) AS order_volume
FROM online_retail
WHERE c6 != 'InvoiceDate'
GROUP BY year, month
ORDER BY year, month;

-- Top 3 Months by Revenue
SELECT 
    strftime('%Y-%m', substr(c6, 7, 4) || '-' || substr(c6, 4, 2) || '-' || substr(c6, 1, 2)) AS year_month,
    SUM(c5 * c7) AS total_revenue
FROM online_retail
WHERE c6 != 'InvoiceDate'
GROUP BY year_month
ORDER BY total_revenue DESC
LIMIT 3;