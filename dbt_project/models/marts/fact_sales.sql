SELECT invoice, stock_code AS product_key, quantity, invoice_date, price, is_return, ROUND(quantity*price, 2) AS amount, 
CAST (COALESCE(customer_id, -1) AS INTEGER) AS customer_key
FROM {{ref('stg_transactions')}}