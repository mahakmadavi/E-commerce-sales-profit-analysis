
-- 1. Display all records
SELECT *
FROM ecommerce_sales;


-- 2. Total number of records
SELECT COUNT(*) AS total_records
FROM ecommerce_sales;


-- 3. Total Sales
SELECT SUM(sales_amount) AS total_sales
FROM ecommerce_sales;


-- 4. Total Profit
SELECT SUM(profit) AS total_profit
FROM ecommerce_sales;


-- 5. Total Unique Orders
SELECT COUNT(DISTINCT order_id) AS total_orders
FROM ecommerce_sales;


-- 6. Total Quantity Sold
SELECT SUM(quantity) AS total_quantity
FROM ecommerce_sales;


-- 7. Category-wise Sales
SELECT
    product_category,
    SUM(sales_amount) AS total_sales
FROM ecommerce_sales
GROUP BY product_category
ORDER BY total_sales DESC;


-- 8. Category-wise Profit
SELECT
    product_category,
    SUM(profit) AS total_profit
FROM ecommerce_sales
GROUP BY product_category
ORDER BY total_profit DESC;


-- 9. Top 10 Products by Sales
SELECT
    product_name,
    SUM(sales_amount) AS total_sales
FROM ecommerce_sales
GROUP BY product_name
ORDER BY total_sales DESC
LIMIT 10;


-- 10. Loss-making Products
SELECT
    product_name,
    SUM(profit) AS total_profit
FROM ecommerce_sales
GROUP BY product_name
HAVING SUM(profit) < 0;


-- 11. Top 10 Customers by Sales
SELECT
    customer_id,
    SUM(sales_amount) AS total_sales
FROM ecommerce_sales
GROUP BY customer_id
ORDER BY total_sales DESC
LIMIT 10;


-- 12. State-wise Sales
SELECT
    state,
    SUM(sales_amount) AS total_sales
FROM ecommerce_sales
GROUP BY state
ORDER BY total_sales DESC;


-- 13. City-wise Profit
SELECT
    city,
    SUM(profit) AS total_profit
FROM ecommerce_sales
GROUP BY city
ORDER BY total_profit DESC;


-- 14. Most Popular Payment Mode
SELECT
    payment_mode,
    COUNT(DISTINCT order_id) AS total_orders
FROM ecommerce_sales
GROUP BY payment_mode
ORDER BY total_orders DESC;


-- 15. Monthly Sales Analysis
SELECT
    DATE_TRUNC('month', order_date) AS sales_month,
    SUM(sales_amount) AS total_sales
FROM ecommerce_sales
GROUP BY DATE_TRUNC('month', order_date)
ORDER BY sales_month;


-- 16. Profit Margin Calculation
SELECT
    ROUND(SUM(profit), 2) AS total_profit,
    ROUND(SUM(sales_amount), 2) AS total_sales,
    ROUND(
        SUM(profit) * 100.0 /
        NULLIF(SUM(sales_amount), 0), 2
    ) AS profit_margin_percentage
FROM ecommerce_sales;


-- 17. Average Order Value
SELECT
    ROUND(
        SUM(sales_amount) /
        NULLIF(COUNT(DISTINCT order_id), 0), 2
    ) AS average_order_value
FROM ecommerce_sales;


-- 18. High Discount and Low Profit Products
SELECT
    product_name,
    AVG(discount) AS average_discount,
    SUM(profit) AS total_profit
FROM ecommerce_sales
GROUP BY product_name
HAVING AVG(discount) > 0.20
   AND SUM(profit) < 1000;


-- 19. Rank Products by Sales
SELECT
    product_name,
    SUM(sales_amount) AS total_sales,
    RANK() OVER (
        ORDER BY SUM(sales_amount) DESC
    ) AS sales_rank
FROM ecommerce_sales
GROUP BY product_name;


-- 20. Profit and Loss Analysis
SELECT
    order_id,
    SUM(profit) AS total_profit,
    CASE
        WHEN SUM(profit) > 0 THEN 'Profit'
        WHEN SUM(profit) < 0 THEN 'Loss'
        ELSE 'No Profit No Loss'
    END AS order_status
FROM ecommerce_sales
GROUP BY order_id;


