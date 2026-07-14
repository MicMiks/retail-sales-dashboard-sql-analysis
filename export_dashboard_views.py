import sqlite3
from pathlib import Path

import pandas as pd


BASE_DIR = Path(__file__).resolve().parent
DATA_DIR = BASE_DIR / "data"
OUTPUT_DIR = BASE_DIR / "dashboard_data"
DB_PATH = DATA_DIR / "retail_sales.db"


QUERIES = {
    "monthly_sales": """
        SELECT
            order_month,
            ROUND(SUM(sales), 2) AS total_sales,
            COUNT(DISTINCT order_id) AS orders
        FROM retail_sales
        GROUP BY order_month
        ORDER BY order_month
    """,
    "category_sales": """
        SELECT
            category,
            ROUND(SUM(sales), 2) AS total_sales,
            COUNT(DISTINCT order_id) AS orders
        FROM retail_sales
        GROUP BY category
        ORDER BY total_sales DESC
    """,
    "region_sales": """
        SELECT
            region,
            ROUND(SUM(sales), 2) AS total_sales,
            COUNT(DISTINCT order_id) AS orders
        FROM retail_sales
        GROUP BY region
        ORDER BY total_sales DESC
    """,
    "segment_sales": """
        SELECT
            segment,
            ROUND(SUM(sales), 2) AS total_sales,
            COUNT(DISTINCT customer_id) AS customer_count,
            COUNT(DISTINCT order_id) AS orders
        FROM retail_sales
        GROUP BY segment
        ORDER BY total_sales DESC
    """,
    "top_products": """
        SELECT
            product_name,
            category,
            sub_category,
            ROUND(SUM(sales), 2) AS total_sales,
            COUNT(DISTINCT order_id) AS orders
        FROM retail_sales
        GROUP BY product_name, category, sub_category
        ORDER BY total_sales DESC
        LIMIT 10
    """,
    "monthly_change": """
        WITH monthly_sales AS (
            SELECT
                order_month,
                ROUND(SUM(sales), 2) AS total_sales
            FROM retail_sales
            GROUP BY order_month
        ),
        monthly_change AS (
            SELECT
                order_month,
                total_sales,
                LAG(total_sales) OVER (ORDER BY order_month) AS previous_month_sales
            FROM monthly_sales
        )
        SELECT
            order_month,
            total_sales,
            previous_month_sales,
            ROUND(total_sales - previous_month_sales, 2) AS sales_change
        FROM monthly_change
        ORDER BY order_month
    """,
}


def main():
    OUTPUT_DIR.mkdir(exist_ok=True)

    with sqlite3.connect(DB_PATH) as connection:
        for name, query in QUERIES.items():
            output_path = OUTPUT_DIR / f"{name}.csv"
            df = pd.read_sql_query(query, connection)
            df.to_csv(output_path, index=False)
            print(f"Saved {output_path}")


if __name__ == "__main__":
    main()
