# E-commerce Sales and Delivery Performance Analysis

An end-to-end analysis of 96K Brazilian e-commerce orders from the Olist dataset, using Python, SQL (MySQL), and Power BI.

## Business questions
- How has revenue grown over time?
- Which states have the highest late-delivery rates?
- How many customers come back to buy again?
- Which product categories earn the most revenue?

## Key findings
- Total revenue: 13.22M across 96,476 orders, with an average order value of 137.04.
- Overall late-delivery rate is 8.12%, and on-time delivery is 91.88%.
- AL has the highest late-delivery rate at 23.9%, while RR has the longest average delivery time at 29 days.
- Repeat-customer rate is 3.00% (2,801 of 93,356 customers).
- Top product categories by revenue: health_beauty, watches_gifts, and bed_bath_table.

## Tools
- **Python (pandas):** data cleaning and feature engineering (`clean.py`)
- **SQL (MySQL):** joins, aggregations, and views (`sql/`)
- **Power BI:** two dashboard pages plus a category analysis page (`olist_dashboard.pbix`)

## Screenshots
![Executive Overview](screenshots/executive_overview.png)
![Delivery Performance](screenshots/delivery_performance.png)
![Category Analysis](screenshots/category_analysis.png)

## Recommendations
- Investigate delivery operations in AL and MA, where late rates are highest.
- Focus retention campaigns on the 97% of customers who buy only once.