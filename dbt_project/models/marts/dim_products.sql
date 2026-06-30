SELECT DISTINCT
  stock_code AS product_key,
  COALESCE(description, 'No description') AS description
FROM {{ref('stg_transactions')}}