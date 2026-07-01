SELECT d.year, d.month, COUNT(*) AS total_orders, SUM(f.is_return) AS total_returns, ROUND(SUM(f.is_return)* 100.0 / COUNT(*), 2) AS return_rate_pct
FROM fact_sales f
JOIN dim_date d ON f.date_key = d.date_key
GROUP BY d.year, d.month
ORDER BY d.year, d.month;