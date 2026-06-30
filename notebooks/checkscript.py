import pandas as pd
import sqlite3

with open('../sql/check_fact_sales.sql', 'r', encoding='utf-8') as f:
  query = f.read()

conn  = sqlite3.connect('../data/shop_v1.db')
df = pd.read_sql(query, conn)
conn.close()

print(df)
print(df['is_return'].value_counts())