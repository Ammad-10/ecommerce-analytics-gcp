# E-commerce Analytics on GCP

End-to-end analytics pipeline for the Olist Brazilian e-commerce dataset, built with Google Cloud Storage, BigQuery, dbt Core, and Looker Studio.

The project turns raw marketplace CSV files into tested staging views and dashboard-ready mart tables for revenue, order, customer, product, and seller analysis.

## Architecture

```text
Olist CSV files
  -> Google Cloud Storage
  -> BigQuery raw tables
  -> dbt staging views
  -> dbt marts tables
  -> Looker Studio dashboard
```

## Tech Stack

| Layer | Technology |
| --- | --- |
| Storage | Google Cloud Storage |
| Warehouse | BigQuery |
| Transformation | dbt Core + dbt-bigquery |
| BI | Looker Studio |
| Dataset | Olist Brazilian E-commerce |

## BigQuery Layers

| Dataset | Purpose |
| --- | --- |
| `olist_raw` | Raw tables loaded from CSV files |
| `olist_analytics_staging` | Cleaned dbt staging views |
| `olist_analytics_marts` | Dashboard-ready fact and dimension tables |

## dbt Models

```text
models/
  staging/
    _sources.yml
    _staging.yml
    stg_customers.sql
    stg_order_items.sql
    stg_orders.sql
    stg_payments.sql
    stg_products.sql
    stg_reviews.sql
    stg_sellers.sql
  marts/
    _marts.yml
    core/
      dim_customers.sql
      dim_dates.sql
      dim_products.sql
      dim_sellers.sql
    finance/
      fct_order_items.sql
      fct_orders.sql
```

## Mart Tables

| Model | Description |
| --- | --- |
| `dim_customers` | Customer geography, order history, and customer segment |
| `dim_dates` | Calendar dimension for date filtering and time analysis |
| `dim_products` | Product attributes, English category names, and product sales metrics |
| `dim_sellers` | Seller geography, revenue, order counts, and late delivery rate |
| `fct_orders` | One row per order with revenue, payment, review, and delivery metrics |
| `fct_order_items` | One row per order item with product, seller, customer, and price metrics |

## Data Quality

The project includes dbt tests for:

- Unique and non-null primary keys
- Accepted order status and customer segment values
- Relationships between fact tables and dimensions

Latest local validation:

```text
dbt run --select staging   PASS=7
dbt test --select staging  PASS=11
dbt run --select marts     PASS=6
dbt test --select marts    PASS=17
```

## Dashboard Pages

The Looker Studio dashboard covers:

- Revenue overview
- Order analytics
- Customer insights
- Seller performance

## Setup

1. Create a GCP project and service account with BigQuery and Cloud Storage access.
2. Upload the Olist CSV files to a GCS bucket.
3. Load the CSVs into a BigQuery dataset named `olist_raw`.
4. Copy `profiles.example.yml` to `~/.dbt/profiles.yml`.
5. Update `project` and `keyfile` in `~/.dbt/profiles.yml`.
6. Install dependencies and validate the project:

```bash
python -m venv .venv
source .venv/bin/activate
python -m pip install dbt-bigquery

dbt debug
dbt run
dbt test
```

## Notes

Service account keys, local virtual environments, logs, and dbt build artifacts are intentionally ignored by Git.

## Author

Ammad Ajaz
