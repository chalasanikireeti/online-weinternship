# Project 1 · Retail data preparation and statistical analysis

**Chalasani Kireeti · Week 2, Part 2 · Microsoft Excel**

This project checks the [Microsoft Financial Sample](https://learn.microsoft.com/en-us/power-bi/create-reports/sample-financial-download) for data quality issues and calculates sales, costs, profit and margin. All **700 records** passed the missing-value and exact-duplicate checks. The cleaned workbook preserves fractional quantities and the discount band `None`, which means no discount.

## Review the workbooks

1. Download [Cleaned_Dataset.xlsx](Cleaned_Dataset.xlsx) and open **Raw Audit** to review the source values and duplicate checks.
2. In **Cleaned Data**, filter the profit column below zero to find losses. Columns K–P calculate the net unit price, unit cost, sales, cost, profit and margin. Data bars show relative sales and quantities.
3. Open [Statistical_Analysis.xlsx](Statistical_Analysis.xlsx) and select **Statistics** to see the ten metrics and segment breakdown. Each workbook includes the records its formulas use.

## What the statistics show

Average sales per record were **169,609.07**, compared with a median of **35,540.20**. Several large sales pull the average upward. The median gives a better sense of a typical monthly line item. Government accounted for **44.2%** of sales, and October 2014 was the strongest month at **12.38 million**.

## Files by task

| Task | Evidence |
|---|---|
| 1. Understand the data | [Original workbook](data/Financial%20Sample.xlsx), [raw CSV](data/Raw_Dataset.csv), [column definitions](data/Dataset_Profile.md) |
| 2. Clean and validate | [Cleaning summary](Cleaning_Summary.txt) and [cleaned CSV](Cleaned_Dataset.csv) |
| 3. Calculate financial fields | [Cleaned workbook](Cleaned_Dataset.xlsx), columns K–P |
| 4. Calculate descriptive statistics | [Statistics workbook](Statistical_Analysis.xlsx) |
| 5. Apply conditional formatting | **Raw Audit** and **Cleaned Data** in the cleaned workbook |
| 6. Interpret results | [Three business observations](Business_Observations.txt) |

[All three projects](../README.md) · [Next project: SQL](../Project_2_SQL_and_Business_Metrics_Analysis/)
