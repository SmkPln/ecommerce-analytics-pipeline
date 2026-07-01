import sqlite3
import sys

def create_indexes_for_db(db_path):

    conn = sqlite3.connect(db_path)
    try:
      cursor = conn.cursor()

      cursor.execute("CREATE INDEX IF NOT EXISTS idx_fact_sales_date_key ON fact_sales(date_key);")
      cursor.execute("CREATE INDEX IF NOT EXISTS idx_fact_sales_customer_key ON fact_sales(customer_key);")
      cursor.execute("CREATE INDEX IF NOT EXISTS idx_fact_sales_invoice ON fact_sales(invoice);")
      cursor.execute("CREATE INDEX IF NOT EXISTS idx_dim_date_date_key ON dim_date(date_key);")
      cursor.execute("CREATE INDEX IF NOT EXISTS idx_dim_customers_customer_key ON dim_customers(customer_key);")
      
      conn.commit()
      print("Indexes created successfully.")
    finally:
      conn.close()
      
if __name__ == '__main__':
    db_path = sys.argv[1]
    create_indexes_for_db(db_path)