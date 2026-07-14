import sqlite3
from pathlib import Path

import pandas as pd


BASE_DIR = Path(__file__).resolve().parent
DATA_DIR = BASE_DIR / "data"
CSV_PATH = DATA_DIR / "retail_sales.csv"
CLEANED_CSV_PATH = DATA_DIR / "retail_sales_cleaned.csv"
DB_PATH = DATA_DIR / "retail_sales.db"


def clean_column_name(column_name):
    return (
        column_name.strip()
        .lower()
        .replace(" ", "_")
        .replace("-", "_")
    )


def main():
    df = pd.read_csv(CSV_PATH, encoding="utf-8-sig")

    df.columns = [clean_column_name(column) for column in df.columns]

    df["order_date"] = pd.to_datetime(df["order_date"], dayfirst=True, errors="coerce")
    df["ship_date"] = pd.to_datetime(df["ship_date"], dayfirst=True, errors="coerce")
    df["sales"] = pd.to_numeric(df["sales"], errors="coerce")

    df = df.dropna(subset=["order_date", "sales"])

    df["order_month"] = df["order_date"].dt.to_period("M").astype(str)
    df["order_year"] = df["order_date"].dt.year

    df.to_csv(CLEANED_CSV_PATH, index=False)

    with sqlite3.connect(DB_PATH) as connection:
        df.to_sql("retail_sales", connection, if_exists="replace", index=False)

    print("Retail sales data loaded successfully.")
    print(f"Rows: {len(df):,}")
    print(f"Columns: {len(df.columns):,}")
    print(f"Cleaned CSV: {CLEANED_CSV_PATH}")
    print(f"SQLite database: {DB_PATH}")
    print("\nColumns:")
    print(list(df.columns))


if __name__ == "__main__":
    main()
