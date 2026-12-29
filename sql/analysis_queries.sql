-- ============================================================
-- Sales Data Analysis — SQL queries
-- Author: Logeshwaran M (Madurai)
--
-- The data is in data/sales_data.csv (sample data, 200 orders).
-- First create a table and import the CSV, then run the queries.
--
-- Example table (works in MySQL / PostgreSQL / SQLite):
--
-- CREATE TABLE sales (
--     date     DATE,
--     product  VARCHAR(100),
--     category VARCHAR(50),
--     city     VARCHAR(50),
--     quantity INT,
--     sales    DECIMAL(10,2),
--     profit   DECIMAL(10,2)
-- );
-- ============================================================


-- 1. Total sales, total profit and total orders
--    SUM() adds all values. COUNT(*) counts the rows (orders).
SELECT
    COUNT(*)        AS total_orders,
    SUM(quantity)   AS total_quantity_sold,
    SUM(sales)      AS total_sales,
    SUM(profit)     AS total_profit
FROM sales;


-- 2. Average order value
--    AVG() gives the average sales value of one order.
SELECT AVG(sales) AS average_order_value
FROM sales;


-- 3. Top 5 products by sales
--    GROUP BY product combines all orders of the same product.
--    ORDER BY ... DESC sorts from highest to lowest.
--    LIMIT 5 keeps only the first 5 rows.
SELECT
    product,
    SUM(quantity) AS quantity_sold,
    SUM(sales)    AS total_sales,
    SUM(profit)   AS total_profit
FROM sales
GROUP BY product
ORDER BY total_sales DESC
LIMIT 5;


-- 4. City-wise sales
--    Which city gives the most sales?
SELECT
    city,
    COUNT(*)     AS total_orders,
    SUM(sales)   AS total_sales,
    SUM(profit)  AS total_profit
FROM sales
GROUP BY city
ORDER BY total_sales DESC;


-- 5. Month-wise sales trend
--    This shows how sales change month by month.
--    Note: DATE_FORMAT is MySQL syntax.
--    In PostgreSQL use TO_CHAR(date, 'YYYY-MM'),
--    in SQLite use strftime('%Y-%m', date).
SELECT
    DATE_FORMAT(date, '%Y-%m') AS month,
    COUNT(*)                   AS total_orders,
    SUM(sales)                 AS total_sales
FROM sales
GROUP BY month
ORDER BY month;


-- 6. Category-wise sales and profit
--    Which category earns the most profit?
SELECT
    category,
    SUM(sales)  AS total_sales,
    SUM(profit) AS total_profit,
    ROUND(SUM(profit) * 100.0 / SUM(sales), 1) AS profit_margin_percent
FROM sales
GROUP BY category
ORDER BY total_profit DESC;


-- 7. Best-selling product in each city (a little advanced)
--    This uses a subquery idea in a simple way:
--    first group by city and product, then sort.
SELECT
    city,
    product,
    SUM(sales) AS total_sales
FROM sales
GROUP BY city, product
ORDER BY city, total_sales DESC;


-- 8. Orders with high profit (profit above 1000)
--    WHERE filters rows before grouping.
SELECT *
FROM sales
WHERE profit > 1000
ORDER BY profit DESC;
