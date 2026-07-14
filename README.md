"""
# Retail Sales Dashboard & SQL Analysis

## Why I built this
Wanted a project that actually used SQL properly, so I grabbed a Superstore-style retail dataset and set myself the task of going from raw CSV to an actual dashboard, using SQL as the main analysis layer.

## Problem Statement
How's sales performing across time, products, segments and regions, and what's actually useful for planning off the back of that?

## The data
Superstore-style retail transaction dataset, 9,800 rows
    - Order Date
    - Customer ID
    - Segment
    - Region
    - Category
    - Sub-Category
    - Product Name
    - Sales

No profit, quantity or discount fields in this one, so I couldn't do margin
analysis. kept the scope to sales performance, segments, products, regions
and monthly trends instead.
Raw file's sitting at:
    data/retail_sales.csv

## Tools used
Excel (for the first look), SQL, Power BI, GitHub.

## Solution
1. Grabbed the dataset.
2. Had a squiz at it in Excel first, just to see what I was dealing with.
3. Cleaned up column names and sorted out the date fields (as they were messy).
4. Loaded it into a SQLite database so I could actually query it properly.
5. Wrote the SQL CTEs, aggregations, window functions for the ranking stuff.
6. Built out dashboard views for sales trends and performance by segment,
   region and product.
7. Exported summary tables ready to plug into Power BI.
8. Put together the actual dashboard — category, region, segment, top
   products, total sales, total orders.
9. Wrote up what I reckon the insights actually mean for the business.

## Questions asked
- What do monthly sales trends look like?
- Which categories are pulling the most sales?
- Who are the standout products?
- Which segments are bringing in the most revenue?
- Which regions are performing best?
- How do products rank within their own category?

## Dashboard
Ended up with:
    - Total Sales
    - Total Orders
    - Monthly Sales Trend
    - Sales by Category
    - Sales by Region
    - Top 10 Products
    - Sales by Customer Segment

(see images/dashboard_screenshot.png)

## What I found
- Total sales: $2,261,536.78
- Total orders: 4,922
- Total customers: 793
- Total products: 1,861
- Consumer segment came out on top by a fair margin
- West region was the strongest performer
- Technology was the highest-earning category
- Best month was November 2018 — no prizes for guessing that's holiday shopping

Nothing here completely shocked me, but seeing the West region pull ahead so
clearly was more decisive than I expected, I'd have guessed it'd be closer
between regions.

## Files
- data/retail_sales.csv            original dataset
- data/retail_sales_cleaned.csv    cleaned version
- data/retail_sales.db             SQLite database used for the SQL work
- sql/sales_analysis.sql           main analysis queries
- sql/dashboard_queries.sql        queries feeding the dashboard
- dashboard_data/                  exported CSVs used in Power BI
- dashboard/Retail Sales Performance Dashboard.pbix   the Power BI file
- images/dashboard_screenshot.png  screenshot of the dashboard
- load_retail_data.py              loads and cleans the data
- export_dashboard_views.py        exports the dashboard-ready tables

## Resume Summary
Analysed 9,800 retail transaction records using SQL (CTEs, aggregations, window functions) to surface sales, product, segment and regional trends. Built a Power BI dashboard covering total sales, orders, monthly trends, top products, segments and regional performance, and turned the findings into planning recommendations.