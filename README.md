# Retail Sales & Inventory Analytics

A SQL-based retail analytics project built using SQLite to analyze sales performance, profitability, supplier performance, product performance, returns and inventory valuation.

**Author:** Harsh Anand
**Database:** SQLite
**Project:** CS50's Introduction to Databases with SQL

## Project Walkthrough

[Watch the project walkthrough on YouTube](https://www.youtube.com/watch?v=BnfzjVKaq6M)

---

## Project Overview

The Retail Sales & Inventory Analytics project transforms raw retail sales and inventory datasets into a structured relational database.

The project uses SQL to explore business performance, identify trends, evaluate profitability and examine inventory conditions.

It demonstrates practical applications of relational database design, data cleaning, SQL querying, aggregation, joins, indexing and reusable database views.

## Business Objectives

The main objectives are:

- Evaluate overall sales performance and profitability.
- Identify monthly revenue and gross profit trends.
- Analyze product and category performance.
- Compare supplier and store performance.
- Examine sales returns and return rates.
- Evaluate inventory quantities and stock status.
- Analyze inventory selling and cost valuations.
- Identify potential inventory data-quality issues.

## Dataset

The project uses two CSV datasets:

- `retail_sales_ml_apl.csv`
- `retail_inventory_ml_apl.csv`

The datasets are imported into staging tables before being transformed into the final relational database structure.

### Database Size

| Table | Records |
|---|---:|
| Sales | 125,751 |
| Inventory | 284,755 |
| Products | 2,326 |
| Suppliers | 30 |
| Stores | 40 |
| Sales Channels | 1 |

The database also contains two staging tables for the original imported datasets.

## Database Structure

The database contains six main relational tables:

| Table | Description |
|---|---|
| `sales` | Sales transaction records |
| `inventory` | Inventory records and valuations |
| `products` | Product information and classifications |
| `suppliers` | Supplier information |
| `stores` | Store information |
| `sales_channels` | Sales channel information |

Two additional staging tables are used:

- `staging_sales`
- `staging_inventory`

The database uses primary keys, foreign keys, UNIQUE constraints and CHECK constraints to maintain data consistency.

### Entity Relationship Diagram

![Retail Sales and Inventory Analytics ERD](assets/mermaid-diagram.png)

## SQL Skills Demonstrated

This project demonstrates the following SQL concepts:

- Database design and normalization
- Primary and foreign keys
- Data types and constraints
- Data cleaning and transformation
- SELECT, WHERE and ORDER BY
- GROUP BY and HAVING
- Aggregate functions
- INNER JOIN
- CASE expressions
- Subqueries
- Date functions
- NULL handling
- Calculated business metrics
- Index creation
- Query execution plans
- SQL views
- Database integrity checks

## Analytical Queries

The project includes 25 analytical SQL queries organized into seven sections.

| Section | Analysis |
|---|---|
| 1 | Overall Sales Performance |
| 2 | Time-Based Sales Analysis |
| 3 | Product and Category Analysis |
| 4 | Supplier and Store Analysis |
| 5 | Return Analysis |
| 6 | Sales Channel Analysis |
| 7 | Inventory Analysis |

The queries are available in `queries.sql`.

## Key Business Insights

The following findings were identified through SQL analysis.

### Overall Sales Performance

| Metric | Result |
|---|---:|
| Non-returned sales records | 118,260 |
| Total quantity sold | 124,542 |
| Gross sales | 11,215,681.26 |
| Total COGS | 6,255,526.82 |
| Gross profit | 4,960,154.44 |
| Gross profit margin | 44.23% |

### Monthly Performance

- December 2025 recorded the highest monthly gross sales at 1,921,348.28.
- April 2026 recorded the lowest monthly gross sales at 540,980.45 among the observed months.
- December 2025 generated gross profit of 855,846.58.

### Supplier Performance

- Vendor 0166 recorded the highest gross sales at 3,519,813.46.
- Vendor 0134 recorded gross profit of 1,502,474.64.
- Supplier return rates varied considerably across suppliers.

### Return Analysis

- Total return records: 7,491.
- Total returned quantity: -7,547.
- Return amount: -733,571.01.
- Overall record-based return rate: 5.96%.

### Inventory Analysis

- Full Price inventory accounted for the largest recorded inventory quantity.
- Clearance inventory had a negative difference between recorded selling value and cost value.
- Negative inventory quantities were identified across multiple stock statuses.

**Note:** Gross profit is calculated as gross sales minus COGS. It does not represent net profit.

## SQL Views

Three reusable SQL views were created.

| View | Purpose |
|---|---|
| `vw_sales_performance` | Overall sales and profitability |
| `vw_supplier_performance` | Supplier-level performance |
| `vw_monthly_sales_trend` | Monthly sales trends |

Example:

```sql
SELECT *
FROM vw_sales_performance;
```

## Indexing and Query Optimization

Six manually created indexes support selected filtering and joining operations.

| Index | Table | Column |
|---|---|---|
| `idx_sales_transaction_date` | sales | transaction_date |
| `idx_sales_is_return` | sales | is_return |
| `idx_sales_supplier_id` | sales | supplier_id |
| `idx_sales_product_id` | sales | product_id |
| `idx_sales_store_id` | sales | store_id |
| `idx_inventory_stock_status` | inventory | stock_status |

`EXPLAIN QUERY PLAN` was used to examine query execution plans and index usage.

## Project Files

```text
retail-sales-and-inventory-analytics/
├── assets/
│   └── mermaid-diagram.png
├── .gitignore
├── DESIGN.md
├── README.md
├── queries.sql
├── schema.sql
└── staging.sql
```

## How to Explore the Project

### Requirements

- SQLite 3
- Git
- Original CSV datasets for rebuilding the database from source

### Inspect the Database

Open the SQLite database:

```bash
sqlite3 retail_analytics.db
```

List tables and views:

```sql
.tables
```

Inspect the database schema:

```sql
.schema
```

Run an analytical query:

```sql
SELECT *
FROM vw_sales_performance;
```

Execute all analytical queries:

```bash
sqlite3 -header -column retail_analytics.db < queries.sql
```

### Database Structure Scripts

The database structure is defined in:

- `schema.sql` — creates the main relational tables.
- `staging.sql` — creates the staging tables.

The original database and CSV files are excluded from the Git repository. The SQL structure scripts alone do not reproduce the complete cleaned dataset; the source data and transformation/loading process are also required.

## Data Limitations

The project has several limitations:

1. Only one sales channel is available, preventing meaningful channel comparisons.
2. All 7,491 return records have blank or whitespace-only return reasons.
3. Negative inventory quantities exist in the source data.
4. Customer-level information is unavailable.
5. The available sales period covers June 2025 to April 2026.
6. The dataset does not provide operating expenses, so net profit cannot be calculated.
7. The database does not receive real-time updates.

These limitations are documented rather than hidden or artificially corrected.

## Database Validation

The database was tested using:

```sql
PRAGMA integrity_check;
```

Result:

```text
ok
```

Foreign key validation:

```sql
PRAGMA foreign_key_check;
```

Result: No violations.

## Conclusion

This project demonstrates the application of SQL and relational database concepts to real-world-style retail business analysis.

It provides a structured foundation for understanding sales performance, profitability, supplier performance, returns and inventory valuation.

The project also demonstrates practical analytical thinking by identifying data limitations and translating raw data into meaningful business metrics.
