SELECT invoice, stock_code, description, quantity, invoice_date, price, customer_id, country, 
CASE WHEN invoice LIKE 'C%' THEN 1 ELSE 0 END AS is_return
FROM {{ source('raw', 'raw_transaction')}}
WHERE price > 0