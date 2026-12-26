# Task 1 · Dataset Understanding

Source: [Microsoft Financial Sample](https://learn.microsoft.com/en-us/power-bi/create-reports/sample-financial-download).

- Original size: 700 records and 16 columns.
- Period: September 2013 to December 2014.
- Grain: monthly financial line items summarizing product, segment and country activity.
- Missing cells: 0. Exact duplicate records: 0.
- Quantity is positive in every source record. Fractional quantities are retained to preserve source precision.
- The literal discount band None denotes no discount.

| Source column | Type | Meaning |
|---|---|---|
| Segment | Categorical | Business/customer segment, used as category |
| Country | Categorical | Country of sales, used as region |
| Product | Categorical | Product name |
| Discount Band | Categorical | Discount grouping |
| Units Sold | Numeric | Quantity sold |
| Manufacturing Price | Numeric | Manufacturing price per unit |
| Sale Price | Numeric | Listed sale price per unit |
| Gross Sales | Numeric | Sales before discounts |
| Discounts | Numeric | Deduction from gross sales |
| Sales | Numeric | Net sales after discounts; source header contains a leading space |
| COGS | Numeric | Cost of goods sold |
| Profit | Numeric | Net sales minus cost |
| Date | Date | Month start date |
| Month Number | Numeric | Month of year |
| Month Name | Categorical | Month name |
| Year | Numeric | Calendar year |

The cleaned workbook retains the required fields with standardized names, adds a record identifier and calculates net unit price, unit cost, total sales, total cost, profit and profit margin.
