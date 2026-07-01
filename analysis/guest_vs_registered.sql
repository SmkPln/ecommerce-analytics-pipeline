SELECT COUNT(*) AS order_count, ROUND(SUM(f.amount) / COUNT(DISTINCT f.invoice), 2) AS avg_order_value, ROUND(SUM(f.amount), 2) AS total_revenue,
       CASE WHEN c.customer_key = -1 THEN 'Guest' ELSE 'Registered' END AS customer_type
FROM fact_sales f
JOIN dim_customers c ON f.customer_key = c.customer_key
WHERE f.is_return = 0
GROUP BY customer_type