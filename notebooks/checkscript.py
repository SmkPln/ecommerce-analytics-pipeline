import pandas as pd
import sqlite3

sql_script = input("Enter the SQL script name: ")
with open(f'../analysis/{sql_script}.sql', 'r', encoding='utf-8') as f:
  query = f.read()

conn  = sqlite3.connect('../data/shop_v1.db')
df = pd.read_sql(query, conn)
conn.close()

print(df)
#print(df.shape)