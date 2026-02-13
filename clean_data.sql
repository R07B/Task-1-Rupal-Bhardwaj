-- Create Table
CREATE TABLE sales (
    order_id VARCHAR(50),
    order_date DATE,
    region VARCHAR(50),
    product_name VARCHAR(255),
    quantity INT,
    discount DECIMAL(5,2),
    profit DECIMAL(10,2),
    shipping_cost DECIMAL(10,2)
);

-- Query 1: Total Sales by Region
SELECT region, SUM(shipping_cost) AS total_sales
FROM sales
GROUP BY region;

-- Query 2: Top 5 Profitable Products
SELECT `Product Name`,
SUM(CAST(`Profit` AS DECIMAL(10,2))) AS total_profit
FROM sales
GROUP BY `Product Name`
ORDER BY total_profit DESC
LIMIT 5;

-- Query 3: Monthly Sales Trend
SELECT DATE_FORMAT(`Order Date`, '%Y-%m') AS month,
SUM(CAST(`Shipping Cost` AS DECIMAL(10,2))) AS monthly_sales
FROM sales
GROUP BY month
ORDER BY month;

-- Query 4: Highest Discount Impact
SELECT discount, SUM(profit) AS total_profit
FROM sales
GROUP BY discount
ORDER BY discount DESC;