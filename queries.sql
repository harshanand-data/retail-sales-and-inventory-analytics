-- ============================================================
-- PROJECT: Retail Sales & Inventory Analytics
-- DATABASE: SQLite
-- PURPOSE: Business analysis using SQL
--
-- This file contains 25 analytical queries covering:
-- 1. Overall Sales Performance
-- 2. Time-Based Analysis
-- 3. Product and Category Analysis
-- 4. Supplier and Store Analysis
-- 5. Return Analysis
-- 6. Sales Channel Analysis
-- 7. Inventory Analysis
-- ============================================================



-- ============================================================
-- SECTION 1: OVERALL SALES PERFORMANCE
-- ============================================================


-- Query 1: Overall Sales Performance
-- Business Question:
-- What are the total sales, COGS and gross profit,
-- excluding returned transactions?

SELECT
    COUNT(*) AS total_records,
    SUM(qty_sold) AS total_quantity,
    ROUND(SUM(sales_amount), 2) AS gross_sales,
    ROUND(SUM(cogs), 2) AS total_cogs,
    ROUND(SUM(sales_amount - cogs), 2) AS gross_profit
FROM sales
WHERE is_return = 0;


-- Query 2: Overall Gross Profit Margin
-- Business Question:
-- What percentage of revenue remains after deducting COGS?

SELECT
    ROUND(
        SUM(sales_amount - cogs) * 100.0
        / NULLIF(SUM(sales_amount), 0),
        2
    ) AS gross_profit_margin
FROM sales
WHERE is_return = 0;



-- ============================================================
-- SECTION 2: TIME-BASED SALES ANALYSIS
-- ============================================================


-- Query 3: Monthly Sales Trend
-- Business Question:
-- How do sales, quantity, COGS and gross profit
-- change from month to month?

SELECT
    SUBSTR(transaction_date, 1, 7) AS sales_month,
    COUNT(*) AS total_records,
    SUM(qty_sold) AS total_quantity,
    ROUND(SUM(sales_amount), 2) AS total_sales,
    ROUND(SUM(cogs), 2) AS total_cogs,
    ROUND(SUM(sales_amount - cogs), 2) AS gross_profit
FROM sales
WHERE is_return = 0
GROUP BY SUBSTR(transaction_date, 1, 7)
ORDER BY sales_month;


-- Query 4: Monthly Revenue Ranking
-- Business Question:
-- Which months generated the highest revenue?

SELECT
    SUBSTR(transaction_date, 1, 7) AS sales_month,
    ROUND(SUM(sales_amount), 2) AS total_revenue,
    ROUND(SUM(sales_amount - cogs), 2) AS gross_profit
FROM sales
WHERE is_return = 0
GROUP BY SUBSTR(transaction_date, 1, 7)
ORDER BY total_revenue DESC;



-- ============================================================
-- SECTION 3: PRODUCT AND CATEGORY ANALYSIS
-- ============================================================


-- Query 5: Category Sales Performance
-- Business Question:
-- Which product categories generate the highest revenue
-- and gross profit?

SELECT
    p.product_category,
    COUNT(*) AS total_records,
    SUM(s.qty_sold) AS total_quantity,
    ROUND(SUM(s.sales_amount), 2) AS total_sales,
    ROUND(SUM(s.cogs), 2) AS total_cogs,
    ROUND(SUM(s.sales_amount - s.cogs), 2) AS gross_profit
FROM sales s
JOIN products p
    ON s.product_id = p.product_id
WHERE s.is_return = 0
GROUP BY p.product_category
ORDER BY total_sales DESC;


-- Query 6: Category Gross Profit Margin
-- Business Question:
-- Which product categories have the highest
-- gross profit margins?

SELECT
    p.product_category,
    ROUND(SUM(s.sales_amount), 2) AS total_sales,
    ROUND(SUM(s.cogs), 2) AS total_cogs,
    ROUND(SUM(s.sales_amount - s.cogs), 2) AS gross_profit,
    ROUND(
        SUM(s.sales_amount - s.cogs) * 100.0
        / NULLIF(SUM(s.sales_amount), 0),
        2
    ) AS gross_profit_margin
FROM sales s
JOIN products p
    ON s.product_id = p.product_id
WHERE s.is_return = 0
GROUP BY p.product_category
ORDER BY gross_profit_margin DESC;


-- Query 11: Top 10 Products by Revenue
-- Business Question:
-- Which products generate the highest revenue?

SELECT
    p.product_no,
    p.product_description,
    p.product_category,
    SUM(s.qty_sold) AS total_quantity,
    ROUND(SUM(s.sales_amount), 2) AS total_revenue,
    ROUND(SUM(s.sales_amount - s.cogs), 2) AS gross_profit
FROM sales s
JOIN products p
    ON s.product_id = p.product_id
WHERE s.is_return = 0
GROUP BY
    p.product_no,
    p.product_description,
    p.product_category
ORDER BY total_revenue DESC
LIMIT 10;


-- Query 12: Top 10 Products by Gross Profit
-- Business Question:
-- Which products contribute the most gross profit?

SELECT
    p.product_no,
    p.product_description,
    p.product_category,
    SUM(s.qty_sold) AS total_quantity,
    ROUND(SUM(s.sales_amount), 2) AS total_revenue,
    ROUND(SUM(s.sales_amount - s.cogs), 2) AS gross_profit
FROM sales s
JOIN products p
    ON s.product_id = p.product_id
WHERE s.is_return = 0
GROUP BY
    p.product_no,
    p.product_description,
    p.product_category
ORDER BY gross_profit DESC
LIMIT 10;


-- Query 13: Top 10 Products by Quantity Sold
-- Business Question:
-- Which products have the highest sales volume?

SELECT
    p.product_no,
    p.product_description,
    p.product_category,
    SUM(s.qty_sold) AS total_quantity,
    ROUND(SUM(s.sales_amount), 2) AS total_revenue,
    ROUND(SUM(s.sales_amount - s.cogs), 2) AS gross_profit
FROM sales s
JOIN products p
    ON s.product_id = p.product_id
WHERE s.is_return = 0
GROUP BY
    p.product_no,
    p.product_description,
    p.product_category
ORDER BY total_quantity DESC
LIMIT 10;



-- ============================================================
-- SECTION 4: SUPPLIER AND STORE ANALYSIS
-- ============================================================


-- Query 7: Supplier Sales Performance
-- Business Question:
-- Which suppliers generate the highest revenue
-- and gross profit?

SELECT
    sp.supplier_name,
    COUNT(*) AS total_records,
    SUM(s.qty_sold) AS total_quantity,
    ROUND(SUM(s.sales_amount), 2) AS total_sales,
    ROUND(SUM(s.cogs), 2) AS total_cogs,
    ROUND(SUM(s.sales_amount - s.cogs), 2) AS gross_profit
FROM sales s
JOIN suppliers sp
    ON s.supplier_id = sp.supplier_id
WHERE s.is_return = 0
GROUP BY sp.supplier_name
ORDER BY total_sales DESC;


-- Query 8: Supplier Gross Profit Margin
-- Business Question:
-- Which suppliers generate the highest gross profit margins?

SELECT
    sp.supplier_name,
    COUNT(*) AS total_records,
    SUM(s.qty_sold) AS total_quantity,
    ROUND(SUM(s.sales_amount), 2) AS total_revenue,
    ROUND(SUM(s.cogs), 2) AS total_cogs,
    ROUND(SUM(s.sales_amount - s.cogs), 2) AS gross_profit,
    ROUND(
        SUM(s.sales_amount - s.cogs) * 100.0
        / NULLIF(SUM(s.sales_amount), 0),
        2
    ) AS gross_profit_margin
FROM sales s
JOIN suppliers sp
    ON s.supplier_id = sp.supplier_id
WHERE s.is_return = 0
GROUP BY sp.supplier_name
ORDER BY gross_profit_margin DESC;


-- Query 9: Store Sales Performance
-- Business Question:
-- Which stores generate the highest revenue
-- and gross profit?

SELECT
    st.store_name,
    st.store_type,
    COUNT(*) AS total_records,
    SUM(s.qty_sold) AS total_quantity,
    ROUND(SUM(s.sales_amount), 2) AS total_sales,
    ROUND(SUM(s.cogs), 2) AS total_cogs,
    ROUND(SUM(s.sales_amount - s.cogs), 2) AS gross_profit
FROM sales s
JOIN stores st
    ON s.store_id = st.store_id
WHERE s.is_return = 0
GROUP BY st.store_name, st.store_type
ORDER BY total_sales DESC;


-- Query 10: Store Gross Profit Margin
-- Business Question:
-- Which stores have the highest gross profit margins?

SELECT
    st.store_name,
    ROUND(SUM(s.sales_amount), 2) AS total_sales,
    ROUND(SUM(s.cogs), 2) AS total_cogs,
    ROUND(SUM(s.sales_amount - s.cogs), 2) AS gross_profit,
    ROUND(
        SUM(s.sales_amount - s.cogs) * 100.0
        / NULLIF(SUM(s.sales_amount), 0),
        2
    ) AS gross_profit_margin
FROM sales s
JOIN stores st
    ON s.store_id = st.store_id
WHERE s.is_return = 0
GROUP BY st.store_name
ORDER BY gross_profit_margin DESC;



-- ============================================================
-- SECTION 5: RETURN ANALYSIS
-- ============================================================


-- Query 14: Overall Return Analysis
-- Business Question:
-- What is the total number of returns and their
-- associated quantities and financial values?

SELECT
    COUNT(*) AS total_returns,
    SUM(qty_sold) AS returned_quantity,
    ROUND(SUM(sales_amount), 2) AS returned_sales_amount,
    ROUND(SUM(cogs), 2) AS returned_cogs
FROM sales
WHERE is_return = 1;


-- Query 15: Return Reason Data Quality
-- Business Question:
-- Are return reasons available and properly populated?

SELECT
    COUNT(*) AS total_returns,
    SUM(
        CASE
            WHEN return_reason IS NULL THEN 1
            ELSE 0
        END
    ) AS null_reasons,
    SUM(
        CASE
            WHEN TRIM(return_reason) = '' THEN 1
            ELSE 0
        END
    ) AS blank_reasons,
    SUM(
        CASE
            WHEN return_reason IS NOT NULL
                 AND TRIM(return_reason) <> ''
            THEN 1
            ELSE 0
        END
    ) AS populated_reasons
FROM sales
WHERE is_return = 1;


-- Query 16: Overall Return Rate
-- Business Question:
-- What percentage of all sales records are returns?

SELECT
    COUNT(*) AS total_sales_records,
    SUM(
        CASE WHEN is_return = 1 THEN 1 ELSE 0 END
    ) AS total_return_records,
    ROUND(
        SUM(CASE WHEN is_return = 1 THEN 1 ELSE 0 END)
        * 100.0 / COUNT(*),
        2
    ) AS return_rate_percentage
FROM sales;


-- Query 17: Return Rate by Product Category
-- Business Question:
-- Which product categories have the highest return rates?

SELECT
    p.product_category,
    COUNT(*) AS total_records,
    SUM(
        CASE WHEN s.is_return = 1 THEN 1 ELSE 0 END
    ) AS total_returns,
    ROUND(
        SUM(CASE WHEN s.is_return = 1 THEN 1 ELSE 0 END)
        * 100.0 / COUNT(*),
        2
    ) AS return_rate_percentage
FROM sales s
JOIN products p
    ON s.product_id = p.product_id
GROUP BY p.product_category
ORDER BY return_rate_percentage DESC;


-- Query 18: Return Rate by Store
-- Business Question:
-- Which stores have the highest return rates?

SELECT
    st.store_name,
    COUNT(*) AS total_records,
    SUM(
        CASE WHEN s.is_return = 1 THEN 1 ELSE 0 END
    ) AS total_returns,
    ROUND(
        SUM(CASE WHEN s.is_return = 1 THEN 1 ELSE 0 END)
        * 100.0 / COUNT(*),
        2
    ) AS return_rate_percentage
FROM sales s
JOIN stores st
    ON s.store_id = st.store_id
GROUP BY st.store_name
ORDER BY return_rate_percentage DESC;


-- Query 19: Monthly Return Trend
-- Business Question:
-- How does the return rate change from month to month?

SELECT
    SUBSTR(transaction_date, 1, 7) AS sales_month,
    COUNT(*) AS total_sales_records,
    SUM(
        CASE WHEN is_return = 1 THEN 1 ELSE 0 END
    ) AS total_return_records,
    ROUND(
        SUM(CASE WHEN is_return = 1 THEN 1 ELSE 0 END)
        * 100.0 / COUNT(*),
        2
    ) AS return_rate_percentage
FROM sales
GROUP BY SUBSTR(transaction_date, 1, 7)
ORDER BY sales_month;


-- Query 20: Return Rate by Supplier
-- Business Question:
-- Which suppliers have the highest return rates?

SELECT
    sp.supplier_name,
    COUNT(*) AS total_records,
    SUM(
        CASE WHEN s.is_return = 1 THEN 1 ELSE 0 END
    ) AS total_returns,
    ROUND(
        SUM(CASE WHEN s.is_return = 1 THEN 1 ELSE 0 END)
        * 100.0 / COUNT(*),
        2
    ) AS return_rate_percentage,
    ROUND(
        SUM(
            CASE
                WHEN s.is_return = 0 THEN s.sales_amount
                ELSE 0
            END
        ),
        2
    ) AS total_revenue
FROM sales s
JOIN suppliers sp
    ON s.supplier_id = sp.supplier_id
GROUP BY sp.supplier_name
ORDER BY return_rate_percentage DESC;



-- ============================================================
-- SECTION 6: SALES CHANNEL ANALYSIS
-- ============================================================


-- Query 21: Sales Performance by Channel
-- Business Question:
-- What are the sales, quantity, gross profit and
-- gross profit margin for each sales channel?

SELECT
    sc.channel_name,
    COUNT(*) AS total_records,
    SUM(s.qty_sold) AS total_quantity,
    ROUND(SUM(s.sales_amount), 2) AS total_sales,
    ROUND(SUM(s.cogs), 2) AS total_cogs,
    ROUND(SUM(s.sales_amount - s.cogs), 2) AS gross_profit,
    ROUND(
        SUM(s.sales_amount - s.cogs) * 100.0
        / NULLIF(SUM(s.sales_amount), 0),
        2
    ) AS gross_profit_margin
FROM sales s
JOIN sales_channels sc
    ON s.channel_id = sc.channel_id
WHERE s.is_return = 0
GROUP BY sc.channel_name;



-- ============================================================
-- SECTION 7: INVENTORY ANALYSIS
-- ============================================================


-- Query 22: Inventory Distribution by Stock Status
-- Business Question:
-- How is inventory distributed across stock statuses?

SELECT
    stock_status,
    COUNT(*) AS total_records,
    SUM(qty_on_hand) AS total_quantity,
    ROUND(AVG(qty_on_hand), 2) AS average_quantity
FROM inventory
GROUP BY stock_status
ORDER BY total_quantity DESC;


-- Query 23: Inventory Valuation by Stock Status
-- Business Question:
-- What are the total selling value and inventory cost
-- across different stock statuses?

SELECT
    stock_status,
    COUNT(*) AS total_records,
    SUM(qty_on_hand) AS total_quantity,
    ROUND(SUM(stocks_selling_amount), 2) AS total_selling_value,
    ROUND(SUM(cost_of_stocks), 2) AS total_inventory_cost
FROM inventory
GROUP BY stock_status
ORDER BY total_selling_value DESC;


-- Query 24: Inventory Valuation Difference
-- Business Question:
-- Which stock statuses have selling values above
-- or below their associated inventory costs?

SELECT
    stock_status,
    ROUND(SUM(stocks_selling_amount), 2) AS total_selling_value,
    ROUND(SUM(cost_of_stocks), 2) AS total_inventory_cost,
    ROUND(
        SUM(stocks_selling_amount) - SUM(cost_of_stocks),
        2
    ) AS valuation_difference,
    ROUND(
        (
            SUM(stocks_selling_amount) - SUM(cost_of_stocks)
        ) * 100.0 / NULLIF(SUM(cost_of_stocks), 0),
        2
    ) AS difference_percentage
FROM inventory
GROUP BY stock_status
ORDER BY valuation_difference DESC;


-- Query 25: Negative Inventory Analysis
-- Business Question:
-- How many negative inventory records exist,
-- and what financial values are associated with them?

SELECT
    stock_status,
    COUNT(*) AS negative_inventory_records,
    SUM(qty_on_hand) AS total_negative_quantity,
    ROUND(SUM(stocks_selling_amount), 2) AS total_selling_value,
    ROUND(SUM(cost_of_stocks), 2) AS total_inventory_cost
FROM inventory
WHERE qty_on_hand < 0
GROUP BY stock_status
ORDER BY negative_inventory_records DESC;


-- ============================================================
-- END OF ANALYTICAL QUERIES
-- TOTAL: 25 QUERIES
-- ============================================================
