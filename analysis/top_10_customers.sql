SELECT f.customer_key, c.customer_label, c.country, SUM(f.amount) AS total_revenue, COUNT(DISTINCT f.invoice) AS order_count
FROM fact_sales f
JOIN dim_customers c ON f.customer_key = c.customer_key
WHERE f.customer_key != -1 AND f.is_return = 0
GROUP BY f.customer_key, c.customer_label, c.country
ORDER BY total_revenue DESC
LIMIT 10;
