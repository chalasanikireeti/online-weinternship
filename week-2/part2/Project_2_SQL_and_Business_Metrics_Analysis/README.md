# Project 2 · SQL and business metrics analysis

**Chalasani Kireeti · Week 2, Part 2 · SQLite**

Twenty queries examine sales, volume and profitability across products, countries and customer segments. **Enterprise generated 19.61 million in sales and lost 614,545.63.** Comparing [sales by category](query_results/15.csv) with [profit by category](query_results/18.csv) shows where a sales ranking alone can mislead.

[Read the results PDF](SQL_Query_Results.pdf) · [Browse all 20 CSV exports](query_results/) · [View the metrics summary](Business_Metrics_Summary.md)

## Run the analysis

Download the project folder and keep the `data` subfolder beside the [SQL script](Retail_Sales_Queries.sql). Open [Retail_Sales.sqlite](Retail_Sales.sqlite) in DB Browser for SQLite to inspect the existing table. To rebuild the database, run the following in this folder with the SQLite command-line tool and a fresh database filename.

```sh
sqlite3 recreated_sales.sqlite < Retail_Sales_Queries.sql
```

The script uses the SQLite shell's CSV import command to load [the cleaned dataset](data/Cleaned_Dataset.csv). It checks the schema and row count before running the analysis. To check the totals in any SQLite client, run this query against the populated database.

```sql
SELECT COUNT(*) AS records,
       ROUND(SUM(total_sales), 2) AS sales,
       ROUND(SUM(profit), 2) AS profit
FROM sales;
```

| Records | Sales | Profit |
|---:|---:|---:|
| 700 | 118,726,350.26 | 16,893,702.26 |

## Query guide

| Queries | Purpose | Example result |
|---|---|---|
| 01–04 | Inspect records, products, categories and regions | [Product and category pairs](query_results/02.csv) |
| 05–08 | Filter and sort sales | [Sales above 100,000](query_results/06.csv) |
| 09–14 | Calculate counts, totals, averages and extremes | [Average sales per record](query_results/12.csv) |
| 15–20 | Compare segments, regions and products | [Top product by sales](query_results/20.csv) |

[Read the business observations](Business_Observations.txt) · [All three projects](../README.md) · [Next project: Power BI](../Project_3_Retail_Sales_Dashboard_and_Visualization/)
