# Project 3 · Retail sales dashboard and visualization

**Chalasani Kireeti · Week 2, Part 2 · Microsoft Power BI**

[View the six-page PDF](PowerBI_Report.pdf) · [Download the native PBIX](Retail_Sales_Dashboard.pbix) · [Open the live Power BI report](https://app.powerbi.com/groups/791be74b-0e7c-41a5-9843-a9b1bfc91e6c/reports/983c5304-6cdb-492c-8b03-bde38dd1c855/9da44164ac5c45366bb1?experience=power-bi)

The PDF and images are available directly on GitHub. The live report requires Power BI workspace access. To explore the data locally, open the PBIX in Power BI Desktop on Windows or download the [interactive HTML dashboard](Retail_Sales_Dashboard.html) and open it in a browser.

![Dashboard showing sales, profit, quantity, record count, average sales and three filters](Dashboard_Screenshot.png)

## Explore the dashboard

The top row shows **118.73M in sales**, **16.89M in profit**, **1.13M units**, **700 records** and **169.61K average sales per record**. Use the category, region and date filters to explore a subset. Clear the filters to restore the totals.

| Page | Question | Preview |
|---|---|---|
| 1. Dashboard | How do the five KPIs change with the filters? | [Overview](screenshots/01_Dashboard.png) |
| 2. Category Sales | Which customer segment leads sales? | [Column chart](screenshots/02_Category_Sales.png) |
| 3. Region Sales | How do the five countries compare? | [Bar chart](screenshots/03_Region_Sales.png) |
| 4. Monthly Sales Trend | When did sales peak? | [Line chart](screenshots/04_Monthly_Sales_Trend.png) |
| 5. Category Sales Share | How much revenue comes from each segment? | [Donut chart](screenshots/05_Category_Sales_Share.png) |
| 6. Product Performance | Which products contribute the most sales and profit? | [Product table](screenshots/06_Product_Performance.png) |

## Findings and decisions

Paseo earned the most profit at **4.80 million**. Enterprise lost **0.61 million** across the period. Review Enterprise discounts and costs before expanding that segment, and check whether inventory can meet demand for Paseo. [Read all five findings and two recommendations](Dashboard_Findings.txt).

## Data and calculations

Power Query applies the cleaning steps to the [Microsoft Financial Sample](https://learn.microsoft.com/en-us/power-bi/create-reports/sample-financial-download). The [cleaned CSV](data/Cleaned_Dataset.csv) contains the matching 700 monthly financial records. Category represents customer segment, and region represents country. See the [KPI definitions and opening instructions](PowerBI_Instructions.txt) for the calculations.

[All three projects](../README.md) · [Excel analysis](../Project_1_Retail_Data_Preparation_and_Statistical_Analysis/) · [SQL analysis](../Project_2_SQL_and_Business_Metrics_Analysis/)
