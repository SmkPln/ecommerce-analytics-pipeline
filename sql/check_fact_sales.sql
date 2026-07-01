SELECT customer_id, country, COUNT(*)
FROM stg_transactions
WHERE customer_id iS NOT NULL
GROUP BY customer_id, country
HAVING customer_id IN (
  SELECT customer_id FROM stg_transactions
  GROUP BY customer_id
  HAVING COUNT(DISTINCT country) > 1
)