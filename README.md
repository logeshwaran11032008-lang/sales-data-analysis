# Sales Data Analysis

A beginner Data Analyst project by **Logeshwaran M**, Madurai, Tamil Nadu.
I am a second-year BCA student at Latha Mathavan Arts and Science College, Madurai,
and I am learning data analytics. This project is my practice work using SQL and Excel.

## Objective

To analyse one year of sales data and answer simple business questions:

- How much total sales and profit did we make?
- Which are the top 5 products?
- Which city gives the most sales?
- How do sales change month by month?
- Which category earns the most profit?

## Tools Used

- **SQL** — for querying and summarising the data
- **Microsoft Excel** — for the dashboard, formulas and chart
- **Microsoft Power BI** — the same CSV file can be loaded into Power BI to build visuals

## Dataset

The file `data/sales_data.csv` contains **sample data** created for learning
(it is not real company data).

- 200 orders, from 2026-01-02 to 2026-12-27
- Columns: `date`, `product`, `category`, `city`, `quantity`, `sales`, `profit`
- Sales and profit values are in Indian Rupees (INR)
- 10 products, 4 categories, 8 cities

## Key Insights

These numbers are calculated from the actual sample data in this repo:

- **Total sales:** ₹3,22,574 from 200 orders (382 items sold)
- **Total profit:** ₹83,596 — a profit margin of about **25.9%**
- **Average order value:** ₹1,612.87
- **Top product:** Bluetooth Headphones — ₹1,02,677 in sales (54 units sold),
  which is about 32% of total sales
- **Top 5 products:** Bluetooth Headphones (₹1,02,677), Backpack (₹45,015),
  Wireless Mouse (₹37,585), Laptop Stand (₹30,938), Desk Lamp (₹29,092)
- **Top city:** Madurai with ₹84,696 in sales, followed by Chennai (₹81,385)
  and Coimbatore (₹53,797)
- **Best category by profit:** Electronics — ₹1,59,643 in sales and ₹37,311.56 in profit
- **Best month:** May 2026 with ₹45,462 in sales, closely followed by December 2026 (₹45,183)

## Project Files

| File | What it is |
|---|---|
| `data/sales_data.csv` | Sample sales dataset (200 rows) |
| `sql/analysis_queries.sql` | SQL queries with comments explaining each one |
| `excel/sales_dashboard.xlsx` | Excel workbook with data, summary formulas and a city-wise sales chart |

## How to Run the SQL Queries

1. Create a table named `sales` with the columns shown at the top of
   `sql/analysis_queries.sql`.
2. Import `data/sales_data.csv` into the table
   (in MySQL Workbench: right-click the table → Table Data Import Wizard).
3. Run the queries one by one. Each query has a comment explaining what it does.

## How to Use the Excel Dashboard

Open `excel/sales_dashboard.xlsx`:

- **Sales Data** sheet — all 200 orders, with filters on
- **Summary** sheet — total sales, profit, average order value and profit margin
  using formulas, a city-wise sales table using `SUMIF`, a chart, and the top 5 products

## What I Learned

- How to use `GROUP BY`, `SUM`, `COUNT`, `AVG`, `ORDER BY` and `LIMIT` in SQL
- How to find top products, top cities and monthly trends from raw data
- How to build an Excel summary with formulas like `SUM`, `AVERAGE` and `SUMIF`
- How to turn numbers into simple insights that anyone can understand

## About Me

- LinkedIn: https://www.linkedin.com/in/logesh-waran-b639a9428
- GitHub: https://github.com/logeshwaran11032008-lang
- Email: logeshwaran11032008@gmail.com

I am looking for Data Analyst internship and learning opportunities.
