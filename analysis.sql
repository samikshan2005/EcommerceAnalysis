CREATE DATABASE ecommerce_analytics;
USE ecommerce_analytics;
CREATE TABLE orders (
    order_id VARCHAR(50),
    order_date DATE,
    ship_date DATE,
    ship_mode VARCHAR(50),
    customer_name VARCHAR(150),
    segment VARCHAR(50),
    state VARCHAR(100),
    country VARCHAR(100),
    market VARCHAR(100),
    region VARCHAR(100),
    product_id VARCHAR(100),
    category VARCHAR(100),
    sub_category VARCHAR(100),
    product_name VARCHAR(255),
    sales DECIMAL(10,2),
    quantity INT,
    discount DECIMAL(5,2),
    profit DECIMAL(10,2),
    shipping_cost DECIMAL(10,2),
    order_priority VARCHAR(50),
    year INT,
    month VARCHAR(20),
    month_num INT,
    quarter INT,
    day INT,
    weekday VARCHAR(20),
    profit_margin DECIMAL(10,2)
);
SELECT * FROM orders LIMIT 10;
SELECT COUNT(*) FROM orders;
SELECT ROUND(SUM(sales),2) AS Total_Sales
FROM orders;
SELECT ROUND(SUM(profit),2) AS Total_Profit
FROM orders;
SELECT COUNT(DISTINCT order_id) AS Total_Orders
FROM orders;
SELECT ROUND(AVG(sales),2) AS Average_Order_Value
FROM orders;
SELECT
customer_name,
ROUND(SUM(sales),2) AS Total_Sales
FROM orders
GROUP BY customer_name
ORDER BY Total_Sales DESC
LIMIT 10;
SELECT
product_name,
ROUND(SUM(sales),2) AS Total_Sales
FROM orders
GROUP BY product_name
ORDER BY Total_Sales DESC
LIMIT 10;
SELECT
category,
ROUND(SUM(sales),2) AS Sales
FROM orders
GROUP BY category
ORDER BY Sales DESC;
SELECT
region,
ROUND(SUM(sales),2) AS Sales
FROM orders
GROUP BY region
ORDER BY Sales DESC;
SELECT
category,
ROUND(SUM(profit),2) AS Profit
FROM orders
GROUP BY category
ORDER BY Profit DESC;
SELECT
state,
ROUND(SUM(sales),2) AS Sales
FROM orders
GROUP BY state
ORDER BY Sales DESC
LIMIT 10;
SELECT
    region,
    ROUND(SUM(sales),2) AS total_sales
FROM orders
GROUP BY region
ORDER BY total_sales DESC;
SELECT
    year,
    month_num,
    ROUND(SUM(sales),2) AS monthly_sales
FROM orders
GROUP BY year, month_num
ORDER BY year, month_num;
SELECT
    state,
    ROUND(SUM(profit),2) AS total_profit
FROM orders
GROUP BY state
ORDER BY total_profit DESC
LIMIT 10;
SELECT
    ship_mode,
    COUNT(*) AS total_orders,
    ROUND(SUM(sales),2) AS total_sales
FROM orders
GROUP BY ship_mode
ORDER BY total_sales DESC;
SELECT
    discount,
    ROUND(AVG(profit),2) AS avg_profit
FROM orders
GROUP BY discount
ORDER BY discount;