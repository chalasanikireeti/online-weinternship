# Week 2 Online Retail Sales Analysis and Prediction

**Chalasani Kireeti**  
WeIntern Data Science Internship

This project starts with the original UCI Online Retail workbook. It cleans the invoice lines, explores positive merchandise sales, and compares models for forecasting the next day's sales.

## Assignment files

| Task | Notebook | PDF and outputs |
| --- | --- | --- |
| 1. Data Cleaning Project | [Data cleaning](notebooks/task1_data_cleaning.ipynb) | [Notebook PDF](reports/task1_data_cleaning.pdf), [cleaning report](reports/task1_cleaning_report.pdf), [quality comparison](outputs/task1_data_quality.csv) |
| 2. Exploratory Data Analysis | [EDA](notebooks/task2_eda.ipynb) | [Notebook PDF](reports/task2_eda.pdf), [charts and column profile](outputs/) |
| 3. Sales Prediction Model | [Sales prediction](notebooks/task3_sales_prediction.ipynb) | [Notebook PDF](reports/task3_sales_prediction.pdf), [model comparison](outputs/task3_model_comparison.csv), [holdout predictions](outputs/task3_holdout_predictions.csv) |

The original [raw workbook](data/raw/Online%20Retail.xlsx) is from Daqing Chen’s [Online Retail dataset, UCI Machine Learning Repository](https://archive.ics.uci.edu/dataset/352/online-retail), DOI [10.24432/C5BW33](https://doi.org/10.24432/C5BW33), [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/). The [cleaned CSV](data/cleaned/online_retail_cleaned.csv) contains a subset of the invoice lines with standardized fields, a calculated sales value, market indicators, and outlier flags.

[Presentation (PowerPoint)](reports/Online%20Retail%20Sales%20Analysis%20and%20Prediction.pptx)

## Run the notebooks

Open a terminal in this folder. Use Python 3.14 (the version used for the saved notebook results). Install the dependencies and launch Jupyter.

```bash
python -m pip install -r requirements.txt
python -m notebook
```

Open the notebooks in numerical order and use **Restart Kernel and Run All Cells**. Task 1 regenerates the cleaned CSV. Tasks 2 and 3 read that CSV. Figures and tables are written to `outputs/`. The notebooks include saved results, and PDF exports are in `reports/`. The combined report covers all three tasks ([PDF](reports/Week%202%20Final%20Report%20-%20Online%20Retail.pdf), [Word](reports/Week%202%20Final%20Report%20-%20Online%20Retail.docx)).

## How to read the results

- Sales are in GBP. The analysis measures positive merchandise sales before returns, excluding fees and administrative lines. Each data row is an invoice line.
- The forecast predicts one day at a time. It uses sales from earlier dates only. The latest 20% of eligible dates form the holdout, and model tuning uses earlier dates.
- The weekly seasonal baseline repeats the sales value from seven days earlier. It gives the regression models a practical benchmark.

## Part 2 · Retail sales analysis

[Part 2 overview](part2/) · [Excel](part2/Project_1_Retail_Data_Preparation_and_Statistical_Analysis/) · [SQL](part2/Project_2_SQL_and_Business_Metrics_Analysis/) · [Power BI](part2/Project_3_Retail_Sales_Dashboard_and_Visualization/)
