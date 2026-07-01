WITH all_customers AS(
  SELECT DISTINCT customer_id
  FROM {{ref('stg_transactions')}}
),
ranked AS (
  SELECT customer_id, country,
  COUNT(*) AS fraq,
  ROW_NUMBER() OVER (PARTITION BY customer_id ORDER BY COUNT(*) DESC) AS rn
  FROM {{ref('stg_transactions')}}
  WHERE country IS NOT NULL
  GROUP BY customer_id, country
)
SELECT 
  CAST(COALESCE(a.customer_id, -1) AS INTEGER) AS customer_key,
  CASE WHEN a.customer_id IS NULL THEN 'GUEST' ELSE CAST(CAST(a.customer_id AS INTEGER) AS TEXT) END AS customer_label, 
  COALESCE(r.country, 'Unknown') AS country
FROM all_customers a
LEFT JOIN ranked r ON a.customer_id = r.customer_id AND r.rn = 1