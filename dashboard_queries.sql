-- Queries for dashboard views.

-- Monthly trend view
SELECT
    order_month,
    ROUND(SUM(sales), 2) AS total_sales,
    COUNT(DISTINCT order_id) AS orders
FROM retail_sales
GROUP BY order_month
ORDER BY order_month;

-- Category performance view
SELECT
    category,
    ROUND(SUM(sales), 2) AS total_sales,
    COUNT(DISTINCT order_id) AS orders
FROM retail_sales
GROUP BY category
ORDER BY total_sales DESC;

-- Regional performance view
SELECT
    region,
    ROUND(SUM(sales), 2) AS total_sales,
    COUNT(DISTINCT order_id) AS orders
FROM retail_sales
GROUP BY region
ORDER BY total_sales DESC;

-- Segment performance view
SELECT
    segment,
    ROUND(SUM(sales), 2) AS total_sales,
    COUNT(DISTINCT customer_id) AS customer_count
FROM retail_sales
GROUP BY segment
ORDER BY total_sales DESC;

-- Top products view
SELECT
    product_name,
    ROUND(SUM(sales), 2) AS total_sales
FROM retail_sales
GROUP BY product_name
ORDER BY total_sales DESC
LIMIT 10;
