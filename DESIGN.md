# Design Document

Harsh Anand

Video overview: (https://www.youtube.com/watch?v=BnfzjVKaq6M)

# Retail Sales & Inventory Analytics

**Author:** Harsh Anand

**Database:** SQLite

**Video overview:** A video walkthrough of the Retail Sales and Inventory Analytics project, demonstrating the Entity Relationship Diagram (ERD), database schema, SQL analytical queries, and selected query outputs.

---

## 1. Scope

### Purpose

The purpose of this database is to analyze retail sales and inventory data using SQL. It is designed to help users understand business performance through sales analysis, profitability measurement, supplier evaluation, product performance, store performance, return analysis and inventory valuation.

The project transforms raw sales and inventory CSV files into a structured relational database. It uses SQL queries and views to generate meaningful business insights.

### Entities Included

The database includes the following entities:

- **Sales:** Transaction-level sales records, including dates, quantities, sales amounts, costs and return information.
- **Inventory:** Inventory records containing stock quantities, stock status, selling values and cost values.
- **Products:** Product identifiers and classification details.
- **Suppliers:** Supplier information associated with sales and inventory.
- **Stores:** Store identifiers and store types.
- **Sales Channels:** Sales channel information.
- **Staging Sales:** Raw imported sales data before transformation.
- **Staging Inventory:** Raw imported inventory data before transformation.

### Outside the Scope

The database does not include:

- Customer profiles or personal information.
- Customer-level purchase histories.
- Employee and staff management.
- Payment processing and payment methods.
- Order shipment and delivery tracking.
- Supplier contract and procurement management.
- Real-time inventory updates.
- Marketing campaign performance.

These areas are outside the scope of the available dataset and the project's analytical objectives.

---

## 2. Functional Requirements

The database should allow users to:

1. Import raw sales and inventory CSV data into staging tables.
2. Transform raw data into structured relational tables.
3. Maintain product, supplier, store and sales channel information.
4. Analyze overall sales performance.
5. Calculate revenue, cost of goods sold (COGS), gross profit and gross profit margin.
6. Analyze monthly sales and profitability trends.
7. Identify top-performing products and categories.
8. Compare supplier and store performance.
9. Analyze sales returns and return rates.
10. Examine inventory quantities and stock status.
11. Calculate inventory selling and cost valuations.
12. Identify negative inventory quantities.
13. Reuse analytical calculations through SQL views.

### Beyond the Scope

The database is not designed to:

- Process live customer orders.
- Automatically update inventory after a transaction.
- Predict future sales or demand.
- Identify individual customers responsible for returns.
- Explain the causes of negative inventory.
- Calculate net profit after operating expenses, taxes and other overheads.

---

## 3. Representation

The database uses a relational structure consisting of six main tables and two staging tables.

### 3.1 Entities and Attributes

#### A. Suppliers

Stores unique supplier information.

| Attribute | Data Type | Constraints |
|---|---|---|
| supplier_id | INTEGER | Primary Key, AUTOINCREMENT |
| supplier_name | TEXT | NOT NULL, UNIQUE |

#### B. Products

Stores product identifiers and classification details.

| Attribute | Data Type | Constraints |
|---|---|---|
| product_id | INTEGER | Primary Key, AUTOINCREMENT |
| product_no | TEXT | NOT NULL, UNIQUE |
| product_description | TEXT | NOT NULL |
| product_division | TEXT | None |
| product_category | TEXT | None |
| product_subcategory | TEXT | None |
| product_segment | TEXT | None |

#### C. Stores

Stores store identification and classification information.

| Attribute | Data Type | Constraints |
|---|---|---|
| store_id | INTEGER | Primary Key, AUTOINCREMENT |
| store_name | TEXT | NOT NULL, UNIQUE |
| store_type | TEXT | None |

#### D. Sales Channels

Stores the available sales channel information.

| Attribute | Data Type | Constraints |
|---|---|---|
| channel_id | INTEGER | Primary Key, AUTOINCREMENT |
| channel_name | TEXT | NOT NULL, UNIQUE |

#### E. Sales

Stores the main sales transaction records.

| Attribute | Data Type | Constraints |
|---|---|---|
| sales_id | INTEGER | Primary Key, AUTOINCREMENT |
| transaction_date | TEXT | NOT NULL |
| sales_type | TEXT | None |
| is_return | INTEGER | NOT NULL, DEFAULT 0, CHECK (0,1) |
| return_reason | TEXT | None |
| supplier_id | INTEGER | NOT NULL, Foreign Key |
| product_id | INTEGER | NOT NULL, Foreign Key |
| store_id | INTEGER | NOT NULL, Foreign Key |
| channel_id | INTEGER | NOT NULL, Foreign Key |
| qty_sold | INTEGER | NOT NULL |
| sales_amount | REAL | NOT NULL |
| cogs | REAL | NOT NULL |
| number_of_transactions | INTEGER | NOT NULL, CHECK >= 0 |

#### F. Inventory

Stores inventory quantities and valuation information.

| Attribute | Data Type | Constraints |
|---|---|---|
| inventory_id | INTEGER | Primary Key, AUTOINCREMENT |
| start_date | TEXT | NOT NULL |
| end_date | TEXT | NOT NULL |
| stock_status | TEXT | None |
| supplier_id | INTEGER | NOT NULL, Foreign Key |
| product_id | INTEGER | NOT NULL, Foreign Key |
| store_id | INTEGER | NOT NULL, Foreign Key |
| channel_id | INTEGER | NOT NULL, Foreign Key |
| qty_on_hand | INTEGER | NOT NULL |
| stocks_selling_amount | REAL | NOT NULL |
| cost_of_stocks | REAL | NOT NULL |
| stock_unit_selling_price | REAL | NOT NULL |
| stock_unit_cost_price | REAL | NOT NULL |

The inventory table also includes a CHECK constraint requiring end_date to be greater than or equal to start_date.

#### G. Staging Tables

Two staging tables are used to import the original CSV files:

- staging_sales
- staging_inventory

Their columns initially use TEXT data types to preserve the imported raw values before cleaning and transformation.

### 3.2 Data Types and Constraints

The database uses the following data types:

- **INTEGER:** Used for primary keys, quantities and numeric flags.
- **TEXT:** Used for names, descriptions, categories and dates.
- **REAL:** Used for sales amounts, costs and inventory valuations.

The design uses primary keys to uniquely identify records and foreign keys to establish relationships between tables.

UNIQUE constraints prevent duplicate supplier names, product numbers, store names and channel names.

CHECK constraints enforce basic data validation, including valid return flags, non-negative transaction counts and valid inventory date ranges.

---

## 4. Relationships

The database follows a relational design with six main entities and their associated relationships.

The relationships are:

1. One supplier can be associated with multiple sales records.
2. One supplier can be associated with multiple inventory records.
3. One product can appear in multiple sales records.
4. One product can appear in multiple inventory records.
5. One store can have multiple sales records.
6. One store can have multiple inventory records.
7. One sales channel can be associated with multiple sales records.
8. One sales channel can be associated with multiple inventory records.

Each sales or inventory record references one supplier, one product, one store and one sales channel.

### Entity Relationship Diagram

![Retail Sales and Inventory Analytics ERD](assets/mermaid-diagram.png)

The staging tables are used for importing and preparing source data. They are not directly involved in the final relational relationships.

---

## 5. Optimizations

The project includes indexes and SQL views to improve query organization and support analytical operations.

### 5.1 Indexes

Six manually created indexes are included.

| Index Name | Table | Column | Purpose |
|---|---|---|---|
| idx_sales_transaction_date | sales | transaction_date | Supports date-based analysis |
| idx_sales_is_return | sales | is_return | Supports return filtering |
| idx_sales_supplier_id | sales | supplier_id | Supports supplier joins |
| idx_sales_product_id | sales | product_id | Supports product joins |
| idx_sales_store_id | sales | store_id | Supports store joins |
| idx_inventory_stock_status | inventory | stock_status | Supports inventory status analysis |

SQLite also automatically creates indexes for primary keys and UNIQUE constraints where required.

### 5.2 Views

Three reusable SQL views were created.

**vw_sales_performance**

Calculates overall non-returned sales performance, including:

- Total sales records.
- Total quantity.
- Gross sales.
- Total COGS.
- Gross profit.
- Gross profit margin.

**vw_supplier_performance**

Provides supplier-level sales and profitability metrics.

It joins the sales and suppliers tables and groups results by supplier.

**vw_monthly_sales_trend**

Provides monthly sales and profitability metrics using SQLite's `strftime()` function to group transaction dates by month.

All three views exclude returned sales records using `is_return = 0`.

### 5.3 Query Optimization and Validation

The project uses EXPLAIN QUERY PLAN to inspect how SQLite executes selected queries and whether indexes are being used.

Database integrity was also checked using:

- PRAGMA integrity_check
- PRAGMA foreign_key_check

The integrity check returned `ok`, and the foreign key check returned no violations.

---

## 6. Analytical Queries

The project includes 25 analytical SQL queries organized into the following categories:

1. Overall Sales Performance
2. Time-Based Sales Analysis
3. Product and Category Analysis
4. Supplier and Store Analysis
5. Return Analysis
6. Sales Channel Analysis
7. Inventory Analysis

These queries examine business performance through aggregations, joins, grouping, filtering, sorting, conditional calculations and ranking.

The analysis includes revenue, gross profit, profitability margins, return rates, inventory quantities and inventory valuations.

---

## 7. Limitations

The database has several limitations based on the available source data.

### 7.1 Limited Sales Channel Information

The dataset contains only one sales channel, Channel Alpha. Therefore, meaningful comparisons between multiple sales channels are not possible.

### 7.2 Missing Return Reasons

All 7,491 return records have blank or whitespace-only return reasons. Consequently, the database cannot identify the reasons behind customer returns.

### 7.3 Negative Inventory Quantities

The inventory dataset contains negative stock quantities across multiple stock statuses.

The database identifies these records but does not modify them because their underlying causes are unknown.

### 7.4 No Customer-Level Information

The dataset does not contain customer identifiers or customer profiles. Therefore, customer retention, customer lifetime value and individual purchasing behaviour cannot be analyzed.

### 7.5 Limited Time Period

The available sales records cover June 2025 through April 2026. This limits long-term trend analysis and year-over-year comparisons.

### 7.6 Gross Profit Is Not Net Profit

The project calculates gross profit as:

Gross Profit = Gross Sales - Cost of Goods Sold

It does not account for operating expenses, taxes, salaries, rent or other business expenses. Therefore, the calculated margin represents gross profit margin rather than net profit margin.

### 7.7 No Real-Time Updates

The database is based on imported CSV files and does not automatically synchronize with a live retail management system.

### 7.8 Data Quality Limitations

The accuracy of the analysis depends on the quality and completeness of the original source data. Missing information and inconsistencies in the source files may affect analytical results.

---

## 8. Conclusion

The Retail Sales & Inventory Analytics project demonstrates how raw retail data can be transformed into a structured relational database using SQLite.

It combines database normalization, primary and foreign key relationships, data validation, SQL joins, aggregate functions, analytical queries, indexes and reusable views.

The resulting database provides a foundation for analyzing retail sales performance, profitability, supplier performance, product performance, returns and inventory valuation.

The project also demonstrates practical SQL skills and the application of database concepts to business intelligence and data analysis.
