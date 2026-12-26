-- SQLite. Run in sqlite3 from the Project 2 folder.
-- Create a fresh DB, then import the shared cleaned CSV.
CREATE TABLE sales (
    record_id TEXT PRIMARY KEY,
    order_date TEXT NOT NULL,
    category TEXT NOT NULL,
    region TEXT NOT NULL,
    product TEXT NOT NULL,
    discount_band TEXT NOT NULL,
    quantity REAL NOT NULL,
    list_price REAL NOT NULL,
    discount REAL NOT NULL,
    source_cogs REAL NOT NULL,
    unit_price REAL NOT NULL,
    unit_cost REAL NOT NULL,
    total_sales REAL NOT NULL,
    total_cost REAL NOT NULL,
    profit REAL NOT NULL,
    profit_margin REAL NOT NULL
);
.mode csv
.import --skip 1 data/Cleaned_Dataset.csv sales

-- Verify schema and import
PRAGMA table_info(sales);
SELECT COUNT(*) FROM sales;

-- 01. All records
SELECT * FROM sales ORDER BY order_date, record_id;

-- 02. Products and categories
SELECT DISTINCT product, category FROM sales ORDER BY product, category;

-- 03. Distinct categories
SELECT DISTINCT category FROM sales ORDER BY category;

-- 04. Distinct regions
SELECT DISTINCT region FROM sales ORDER BY region;

-- 05. Records in Canada
SELECT * FROM sales WHERE region = 'Canada' ORDER BY order_date, record_id;

-- 06. Sales above 100,000
SELECT * FROM sales WHERE total_sales > 100000 ORDER BY total_sales DESC;

-- 07. Sales descending
SELECT record_id, product, total_sales FROM sales ORDER BY total_sales DESC, record_id;

-- 08. Sales ascending
SELECT record_id, product, total_sales FROM sales ORDER BY total_sales ASC, record_id;

-- 09. Record count
SELECT COUNT(*) AS record_count FROM sales;

-- 10. Total sales
SELECT ROUND(SUM(total_sales),2) AS total_sales FROM sales;

-- 11. Total profit
SELECT ROUND(SUM(profit),2) AS total_profit FROM sales;

-- 12. Average sales
SELECT ROUND(AVG(total_sales),2) AS avg_sales FROM sales;

-- 13. Maximum sales
SELECT MAX(total_sales) AS max_sales FROM sales;

-- 14. Minimum sales
SELECT MIN(total_sales) AS min_sales FROM sales;

-- 15. Sales by category
SELECT category, ROUND(SUM(total_sales),2) AS sales FROM sales GROUP BY category ORDER BY sales DESC;

-- 16. Sales by region
SELECT region, ROUND(SUM(total_sales),2) AS sales FROM sales GROUP BY region ORDER BY sales DESC;

-- 17. Units by product
SELECT product, SUM(quantity) AS units FROM sales GROUP BY product ORDER BY units DESC;

-- 18. Profit by category
SELECT category, ROUND(SUM(profit),2) AS profit FROM sales GROUP BY category ORDER BY profit DESC;

-- 19. Record count by region
SELECT region, COUNT(*) AS records FROM sales GROUP BY region ORDER BY records DESC, region;

-- 20. Best product by sales
SELECT product, ROUND(SUM(total_sales),2) AS sales FROM sales GROUP BY product ORDER BY sales DESC LIMIT 1;
