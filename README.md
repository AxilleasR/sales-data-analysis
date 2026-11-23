# Superstore Sales Analysis

## Project Overview

This project analyzes retail sales data to evaluate business performance, identify profitability issues and provide business recommendations.

The analysis was performed using Excel, SQL, Python and Power BI.

## Dataset

The Superstore dataset contains:

- 10,194 sales lines
- 5,111 unique orders
- 3 product categories
- 17 product sub-categories
- Sales data from 2023 to 2026

The dataset includes information about sales, profit, discounts, products, customers and returned orders.

## Tools and Technologies

- **Excel:** Data cleaning, validation and initial analysis.
- **SQL (MySQL):** Data aggregation, joins, window functions.
- **Python:** Exploratory data analysis, descriptive statistics and data visualization using Pandas, Matplotlib and Seaborn.
- **Power BI:** Interactive dashboard, data modeling, DAX measures and filters.

## Business Questions

- Which product categories and sub-categories are the most profitable?
- How are discounts related to profitability?
- Which categories have the highest risk of loss?
- How do sales and profit change over time?
- Which product groups are more frequently associated with returned orders?

## Key Performance Indicators

| Metric | Value |
|---|---:|
| Total Sales | 2,326,534.35 |
| Total Profit | 292,296.81 |
| Profit Margin | 12.56% |
| Total Orders | 5,111 |
| Return Rate | 5.79% |
| Loss Rate | 18.65% |

## Key Findings

- Furniture has the lowest profit margin (2.61%) and the highest loss rate (33.26%).
- Higher discounts are associated with lower profitability, especially for Tables.
- Sales lines above 1,000 generate 42.83% of total sales and 50.91% of total profit.
- Total profit increased every year during the analyzed period.
- November has the highest average sales, while December has the highest average profit.
- Machines have the highest percentage of sales lines associated with returned orders.

## Business Recommendations

- Review the pricing and discount strategy for low-profit products.
- Monitor products with a high frequency of losses.
- Use seasonal sales patterns for inventory planning.
- Investigate the reasons behind returned orders.

## Power BI Dashboard

The interactive dashboard provides an overview of sales performance, profitability and loss rates, with filters for year, region and product category.

![Power BI Dashboard](dashboard.png)

## Limitations

The analysis is based on historical data. The relationships identified do not prove cause and effect.

Returns are recorded at the order level, so individual returned products cannot be identified.
