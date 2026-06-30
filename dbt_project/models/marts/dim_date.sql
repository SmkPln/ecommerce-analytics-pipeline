SELECT DISTINCT 
  DATE(invoice_date) AS date_key,
  DATE(invoice_date) AS full_date,
  CAST(strftime('%Y', invoice_date) AS INTEGER) AS year,
  CAST(strftime('%m', invoice_date) AS INTEGER) AS month,
  CAST(strftime('%d', invoice_date) AS INTEGER) AS day,
  CASE
    WHEN CAST(strftime('%m', invoice_date) AS INTEGER) IN (1,2,3) THEN 1
    WHEN CAST(strftime('%m', invoice_date) AS INTEGER) IN (4,5,6) THEN 2
    WHEN CAST(strftime('%m', invoice_date) AS INTEGER) IN (7,8,9) THEN 3
    ELSE 4
  END AS quarter,
  CASE CAST(strftime('%w', invoice_date) AS INTEGER) 
    WHEN 0 THEN 'Su' WHEN 1 THEN 'Mo' WHEN 2 THEN 'Tu' WHEN 3 THEN 'We' 
    WHEN 4 THEN 'Th' WHEN 5 THEN 'Fr' WHEN 6 THEN 'Sa'
  END AS day_of_week,
  CASE WHEN CAST(strftime('%w', invoice_date) AS INTEGER) IN (0,6) THEN 1 ELSE 0 END AS is_weekend 
  FROM {{ref('stg_transactions')}}
