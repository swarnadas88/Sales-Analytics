CREATE TABLE sales_data (
row_id INT,
order_id VARCHAR(20),
order_date DATE,
ship_date DATE,
ship_mode VARCHAR(30),
customer_id VARCHAR(20),
customer_name VARCHAR(100),
segment VARCHAR(30),
country VARCHAR(50),
city VARCHAR(50),
state VARCHAR(50),
postal_code VARCHAR(20),
region VARCHAR(20),
product_id VARCHAR(30),
category VARCHAR(30),
sub_category VARCHAR(50),
product_name VARCHAR(255),
sales DECIMAL(10,2),
quantity INT,
discount DECIMAL(4,2),
profit DECIMAL(10,2),
year INT,
month VARCHAR(15),
profit_margin DECIMAL(5,2),
month_number INT
);

SELECT COUNT(*)
FROM sales_data;

# Total Revenue
SELECT SUM(sales) AS total_revenue
FROM sales_data;

# Total Profit
SELECT SUM(profit) AS total_profit
FROM sales_data;

# Total Orders
SELECT COUNT(DISTINCT order_id) AS total_orders
FROM sales_data;

# Total Customers
SELECT COUNT(DISTINCT customer_id) AS total_customers
FROM sales_data;

# Total Sales by Category
SELECT
    category,
    SUM(sales) AS total_sales
FROM sales_data
GROUP BY category
ORDER BY total_sales DESC;

# Total Profit by Category
SELECT
    category,
    SUM(profit) AS total_profit
FROM sales_data
GROUP BY category
ORDER BY total_profit DESC;

# Total Sales by Region
SELECT
    region,
    SUM(sales) AS total_sales
FROM sales_data
GROUP BY region
ORDER BY total_sales DESC;

# Top 10 Products by Revenue
SELECT
    product_name,
    SUM(sales) AS revenue
FROM sales_data
GROUP BY product_name
ORDER BY revenue DESC
LIMIT 10;

#  Top 10 Customers by Sales
SELECT
    customer_name,
    SUM(sales) AS total_spent
FROM sales_data
GROUP BY customer_name
ORDER BY total_spent DESC
LIMIT 10;

# Monthly Sales
SELECT
    month,
    SUM(sales) AS monthly_sales
FROM sales_data
GROUP BY month
ORDER BY MIN(month_number);

#  Profit by Sub-Category
SELECT
    sub_category,
    SUM(profit) AS total_profit
FROM sales_data
GROUP BY sub_category
ORDER BY total_profit DESC;

# Sales by Segment
SELECT
    segment,
    SUM(sales) AS total_sales
FROM sales_data
GROUP BY segment
ORDER BY total_sales DESC;

# Average Discount by Category
SELECT
    category,
    AVG(discount) AS average_discount
FROM sales_data
GROUP BY category;

# Products with High Sales but Low Profit
SELECT
    product_name,
    SUM(sales) AS total_sales,
    SUM(profit) AS total_profit
FROM sales_data
GROUP BY product_name
HAVING SUM(sales) > 5000
   AND SUM(profit) < 500
ORDER BY total_sales DESC;

#  Top 10 States by Sales
SELECT
    state,
    SUM(sales) AS total_sales
FROM sales_data
GROUP BY state
ORDER BY total_sales DESC
LIMIT 10;