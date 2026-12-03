# Retail Branch Sales Dashboard | Python, SQL Server, Power BI

## Overview
Sales analysis for a retail branch using data from February to July 2026. Three tools, each with a clear job: Python cleans the data, SQL Server answers the business questions, Power BI presents the results.

## Workflow
1. **Cleaning with Python** (`clean_sales_data.py`)
   - Payment type was a separate row between invoices. Backward fill copied it to every invoice row, then the extra rows were removed.
   - Fixed values written in two different ways.
   - Filled missing unit costs from the same item.
   - Renamed all columns to English.
2. **Analysis with SQL Server**: loaded the clean data and wrote queries for data quality checks, monthly sales and profit, top items and customers, payment mix, most returned items, peak hours, and items that lose money.
3. **Preparing data for Power BI**: one final query on a clean view, so Power BI gets ready data and not the raw file.
4. **Dashboard in Power BI**: filters for payment method, month and weekday. The header is built with HTML and CSS.

## Results
- Net sales: 16.23M EGP from 5,137 invoices
- Average invoice: 3,159 EGP
- Return rate: 9.8% of gross sales
- Friday is the strongest day (3.3M EGP), Wednesday the weakest (1.5M EGP)
- About 70% of sales paid by card, about 28% in cash

## Recommendations
- Check the top item. It leads in sales but also in returns, at roughly 14% of its gross sales, higher than the branch average.
- Plan the week better: run offers on Wednesday, and prepare stock and staff for Friday and Saturday.
- Record the reason for each return, so future analysis can explain why items come back.

## Files
- `clean_sales_data.py`: data cleaning script
- `sql/sales_analysis.sql`: SQL Server queries (analysis and the final Power BI source query)
- `images/`: dashboard screenshots (to add)

## Tools
Python (pandas) | SQL Server | Power BI | HTML/CSS
