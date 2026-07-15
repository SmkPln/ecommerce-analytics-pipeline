# E-Commerce Analytics Pipeline

## Overview

This project builds an ELT pipeline that transforms raw
e-commerce transactions from Excel into an analytical
Star Schema in SQLite, enabling business insights
through SQL reports.

## Tech Stack

- Python (pandas, sqlite3)
- dbt (data build tool)
- SQLite
- Git

## Data

- Source: Online Retail II Dataset (UCI Machine Learning Repository)
- 521 771 transactions, 4000+ unique customers, 38 countries

## Pipeline Steps

**1. Extract & Load** (`etl/extract_raw.py`)
Reads the Online Retail II Excel dataset and loads raw data
into SQLite as-is, without transformations.

**2. Transform** (`dbt_project/models/`)
dbt handles all transformations in two layers:

- **Staging** (`stg_transactions`) — data cleaning:
  normalize status, filter invalid prices, flag returns
- **Marts** — Star Schema:
  - `dim_customers` — unique customers (guests handled as customer_key=-1)
  - `dim_products` — unique products (most frequent description per SKU)
  - `dim_date` — date dimension with year/month/quarter/day_of_week
  - `fact_sales` — all transactions with amount, is_return flag

**3. Data Quality** (`dbt_project/models/marts/schema.yml`)
10 dbt tests: unique keys, not_null constraints,
referential integrity (relationships) between fact and dimensions.

## Data Model

```Python
raw_transaction (521,771 rows)
        │
        ▼
stg_transactions (cleaned)
        │
   ┌────┼────┬────────┐
   ▼    ▼    ▼        ▼
dim_   dim_  dim_   fact_
cust  prod  date   sales
```

## Business Analytics

1. `revenue_by_month` — Monthly revenue for 2009-2010, sorted by date.
2. `top_10_customers` — Top 10 customers by total revenue (registered only, excluding returns).
3. `revenue_by_country` — Top 5 countries by total revenue.
4. `return_rate` — Monthly return rate as a percentage of total transactions.
5. `guest_vs_registered` — Comparison of guest and registered customers by revenue, order count and average order value

## Key Findings

- **Guest customers** have ~2x higher average order value
  than registered users ($848 vs $459), suggesting B2B
  bulk purchases without registration.
- **Revenue peaks** in October-November (seasonal pattern
  before Christmas), with November 2010 reaching $1.47M —
  the highest month in the dataset.
- **Return rate** stays low (1.5-2.8%), with the lowest
  rates during the holiday season (November-December).
- **United Kingdom** accounts for ~70% of total revenue
  ($7M out of $10M).

## How to Run

1. Download dataset: [Online Retail II](https://archive.ics.uci.edu/dataset/502/online+retail+ii)
   and place it in `data/raw/online_retail_II.xlsx`
2. Install dependencies:

```bash
   pip install pandas openpyxl dbt-sqlite
```

3. Extract & Load raw data:

```bash
   python etl/extract_raw.py
```

4. Run dbt transformations:

```bash
   cd dbt_project
   dbt run
   dbt test
```

5. Create indexes for query performance:

```bash
   python notebooks/create_indexes_for_db.py data/shop_v1.db
```

6. Run business analytics queries in `analysis/` folder
