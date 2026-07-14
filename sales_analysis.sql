-- Retail Sales Dashboard & SQL Analysis
-- Dataset table: retail_sales

-- 1. Preview data
SELECT *
FROM retail_sales
LIMIT 10;

-- 2. Overall sales KPIs
SELECT
    COUNT(*) AS total_rows,
    COUNT(DISTINCT order_id) AS total_orders,
    COUNT(DISTINCT customer_id) AS total_customers,
    COUNT(DISTINCT product_id) AS total_products,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(AVG(sales), 2) AS average_line_sale
FROM retail_sales;

-- 3. Monthly sales trend
SELECT
    order_month,
    COUNT(DISTINCT order_id) AS orders,
    ROUND(SUM(sales), 2) AS total_sales
FROM retail_sales
GROUP BY order_month
ORDER BY order_month;

-- 4. Sales by customer segment
SELECT
    segment,
    COUNT(DISTINCT customer_id) AS customers,
    COUNT(DISTINCT order_id) AS orders,
    ROUND(SUM(sales), 2) AS total_sales
FROM retail_sales
GROUP BY segment
ORDER BY total_sales DESC;

-- 5. Sales by region
SELECT
    region,
    COUNT(DISTINCT order_id) AS orders,
    ROUND(SUM(sales), 2) AS total_sales
FROM retail_sales
GROUP BY region
ORDER BY total_sales DESC;

-- 6. Sales by category and sub-category
SELECT
    category,
    sub_category,
    COUNT(DISTINCT order_id) AS orders,
    ROUND(SUM(sales), 2) AS total_sales
FROM retail_sales
GROUP BY category, sub_category
ORDER BY total_sales DESC;

-- 7. Top 10 products by sales
SELECT
    product_name,
    category,
    sub_category,
    ROUND(SUM(sales), 2) AS total_sales,
    COUNT(DISTINCT order_id) AS orders
FROM retail_sales
GROUP BY product_name, category, sub_category
ORDER BY total_sales DESC
LIMIT 10;

-- 8. CTE: monthly sales with month-over-month change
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
ORDER BY order_month;

-- 9. Window function: rank products inside each category by sales
WITH product_sales AS (
    SELECT
        category,
        product_name,
        ROUND(SUM(sales), 2) AS total_sales
    FROM retail_sales
    GROUP BY category, product_name
)
SELECT
    category,
    product_name,
    total_sales,
    RANK() OVER (
        PARTITION BY category
        ORDER BY total_sales DESC
    ) AS sales_rank
FROM product_sales
ORDER BY category, sales_rank;

-- 10. Window function: top customers by total sales
WITH customer_sales AS (
    SELECT
        customer_id,
        customer_name,
        segment,
        ROUND(SUM(sales), 2) AS total_sales
    FROM retail_sales
    GROUP BY customer_id, customer_name, segment
)
SELECT
    customer_id,
    customer_name,
    segment,
    total_sales,
    RANK() OVER (ORDER BY total_sales DESC) AS customer_sales_rank
FROM customer_sales
ORDER BY customer_sales_rank
LIMIT 20;
