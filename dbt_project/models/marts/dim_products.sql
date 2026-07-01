WITH all_products AS(
 SELECT DISTINCT stock_code
 FROM {{ref('stg_transactions')}}
), 
ranked AS(
  SELECT
    stock_code,
    description,
    COUNT(*) AS freq,
    ROW_NUMBER() OVER (PARTITION BY stock_code ORDER BY COUNT(*) DESC) AS rn
    FROM {{ref('stg_transactions')}}
    WHERE description IS NOT NULL
    GROUP BY stock_code, description
  )
SELECT a.stock_code AS product_key,
COALESCE(r.description, 'No description') AS description
FROM all_products a
LEFT JOIN ranked r ON a.stock_code = r.stock_code AND r.rn =1
