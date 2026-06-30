SELECT DISTINCT
  CAST(COALESCE(customer_id, -1) AS INTEGER) AS customer_key,
  CASE WHEN customer_id IS NULL THEN 'GUEST' ELSE CAST(customer_id AS TEXT) END AS customer_label, country
FROM {{ref('stg_transactions')}}