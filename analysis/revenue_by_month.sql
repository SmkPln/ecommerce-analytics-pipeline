SELECT d.year, d.month, SUM(f.amount) AS total_revenue
FROM fact_sales f
JOIN dim_date d ON f.date_key = d.date_key
WHERE f.is_return = 0
GROUP BY d.year, d.month
ORDER BY d.year, d.month;