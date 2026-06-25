import pandas as pd

df = pd.read_excel('data/raw/online_retail_II.xlsx', sheet_name='Year 2009-2010')

weird_rows = df[(~df['Invoice'].str.startswith('C', na=False)) & (df['Quantity'] < 0) & (df['Price'] > 0)]

print(weird_rows.shape[0])
print(weird_rows.head(10))
