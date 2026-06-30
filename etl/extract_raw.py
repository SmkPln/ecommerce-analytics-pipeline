import sqlite3
import pandas as pd
import re

XLSX_PATH = '../data/raw/online_retail_II.xlsx'
DB_PATH = '../data/shop_v1.db'

def to_snake_case(name):
    s1 = re.sub("(.)([A-Z][a-z]+)", r"\1_\2", name)
    return re.sub("([a-z0-9])([A-Z])", r"\1_\2", s1).lower()

def extract() -> pd.DataFrame:
  df = pd.read_excel(XLSX_PATH, sheet_name='Year 2009-2010')
  if df.empty:
    raise ValueError(f"XLSX файл порожній: {XLSX_PATH}")
  df = df.rename(columns={'Customer ID': 'customer_id'})
  df = df.rename(columns=to_snake_case)
  
  conn = sqlite3.connect(DB_PATH)
  try:
      df.to_sql(name='raw_transaction', con=conn, if_exists="replace", index=False)
  finally:
      conn.close()
  print("DB is save")

  return df.to_json()



extract()