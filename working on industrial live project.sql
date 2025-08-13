-- 1 create a database named "ecommerce_sales_data

create database if not exists ecommerce_sales_data
select database()
use  ecommerce_sales_data
show databases

-- create a table inside that by the help of anaconda prompt


CREATE TABLE ecommerce_sales_data (
    row_id DECIMAL(38, 0) NOT NULL, 
    order_id VARCHAR(14) NOT NULL, 
    order_date DATE NOT NULL, 
    ship_date DATE NOT NULL, 
    ship_mode VARCHAR(14) NOT NULL, 
    customer_id VARCHAR(8) NOT NULL, 
    customer_name VARCHAR(50) NOT NULL, 
    segment VARCHAR(20) NOT NULL, 
    country VARCHAR(50) NOT NULL, 
    city VARCHAR(50) NOT NULL, 
    state VARCHAR(50) NOT NULL, 
    postal_code DECIMAL(10, 0) NOT NULL, 
    region VARCHAR(20) NOT NULL, 
    product_id VARCHAR(20) NOT NULL, 
    category VARCHAR(30) NOT NULL, 
    sub_category VARCHAR(30) NOT NULL, 
    product_name VARCHAR(150) NOT NULL, 
    sales DECIMAL(12, 4) NOT NULL, 
    quantity INTEGER NOT NULL, 
    discount DECIMAL(5, 2) NOT NULL, 
    profit DECIMAL(12, 4) NOT NULL
);

show tables
desc ecommerce_sales_data

-- 3 load data availabel in ecommerce_sales_data.csv file to the ecommerce_sales_data table
-- famous error : mysql is running at secure-file-private option so it cannot execute this statement 



LOAD DATA INFILE "C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/ecommerce_sales_data.csv"
INTO TABLE ecommerce_sales_data
FIELDS TERMINATED BY ',' 
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

desc ecommerce_sales_data

select * from ecommerce_sales_data

-- 1 Who is the most recent customer (based on last order date)?

select customer_id, customer_name, max(order_date) as last_order_date
from ecommerce_sales_data 
group by customer_id, customer_name
order by  last_order_date
limit 1 ;

 -- 2 Which countries have the most orders?
 
 select  country, count(distinct order_id) as total_orders
 from ecommerce_sales_data 
 group by country
 order by total_orders desc ;
 
 -- 3. Top 3 orders by total sales value
 
 select order_id, sum(sales) as total_sales
 from ecommerce_sales_data 
 group by order_id
 order by total_sales
 limit 3 ;
 
 
-- 4  Which city generated the highest total revenue?

select city, sum(sales)  as total_revenue
 from ecommerce_sales_data 
 group by city
 order by  total_revenue desc 
 limit 1 ;
 
 -- 5  Who is the best customer (highest total spend)?
 
 select customer_id, customer_name, sum(sales) as highest_total_spend
  from ecommerce_sales_data
  group by customer_id, customer_name
  order by highest_total_spend desc
  limit 1;
  
 -- 6 Find all customers who bought products in the 'Furniture' category
 
 select  distinct customer_id, customer_name
 from ecommerce_sales_data
 where category = "furniture"
 order by customer_name

-- 7 Top 10 most sold sub-categories by quantity

select sub_category, sum(quantity) as total_quantity
from  ecommerce_sales_data
group by sub_category
order by total_quantity desc
limit 10;

-- 8 List all products with sales higher than the average product sales

SELECT product_id, product_name, SUM(sales) AS total_sales
FROM ecommerce_sales_data
GROUP BY product_id, product_name
HAVING SUM(sales) > (
    SELECT AVG(total_sales_per_product)
    FROM (
        SELECT SUM(sales) AS total_sales_per_product
        FROM ecommerce_sales_data
        GROUP BY product_id
    ) AS subquery
)
ORDER BY total_sales DESC;

-- 9 Customer spending on each category

select customer_name, customer_id, category, sum(sales) as total_spent
from ecommerce_sales_data
group by customer_name, customer_id, category
order by total_spent desc;

-- 10  Most popular sub-category per region (based on total sales)

SELECT region, sub_category, total_sales
FROM (
    SELECT region, sub_category, SUM(sales) AS total_sales,
           RANK() OVER (PARTITION BY region ORDER BY SUM(sales) DESC) AS rnk
    FROM ecommerce_sales_data
    GROUP BY region, sub_category
) ranked
WHERE rnk = 1;

-- 11 Find the discount range that yields the highest average profit margin
SELECT 
    CASE 
        WHEN discount = 0 THEN 'No Discount'
        WHEN discount > 0 AND discount <= 0.1 THEN '0-10%'
        WHEN discount > 0.1 AND discount <= 0.2 THEN '10-20%'
        WHEN discount > 0.2 AND discount <= 0.3 THEN '20-30%'
        ELSE 'Above 30%'
    END AS discount_range,
    ROUND(AVG(profit / NULLIF(sales, 0) * 100), 2) AS avg_profit_margin_percent
FROM ecommerce_sales_data
GROUP BY discount_range
ORDER BY avg_profit_margin_percent DESC;

-- 12 Calculate Year-over-Year Sales Growth

SELECT 
    EXTRACT(YEAR FROM order_date) AS year,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(
        (SUM(sales) - LAG(SUM(sales)) OVER (ORDER BY EXTRACT(YEAR FROM order_date))) 
        / NULLIF(LAG(SUM(sales)) OVER (ORDER BY EXTRACT(YEAR FROM order_date)), 0) * 100, 
        2
    ) AS yoy_growth_percent
FROM ecommerce_sales_data
GROUP BY year
ORDER BY year;


-- 13 Calculate Customer Lifetime Value (CLV)

SELECT 
    customer_id,
    customer_name,
    ROUND(SUM(sales), 2) AS lifetime_value,
    COUNT(DISTINCT order_id) AS total_orders,
    ROUND(AVG(sales), 2) AS avg_order_value
FROM ecommerce_sales_data
GROUP BY customer_id, customer_name
ORDER BY lifetime_value DESC
LIMIT 10;

-- 14 Find Products with the Best Profit-to-Sales Ratio

SELECT 
    product_id,
    product_name,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit,
    ROUND(SUM(profit) / NULLIF(SUM(sales), 0) * 100, 2) AS profit_margin_percent
FROM ecommerce_sales_data
GROUP BY product_id, product_name
ORDER BY profit_margin_percent DESC
LIMIT 10;


-- 15 Month-over-Month  Sales Trend Analysis

SELECT 
    DATE_FORMAT(order_date, '%Y-%m') AS yearmonth,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(
        (SUM(sales) - LAG(SUM(sales)) OVER (ORDER BY DATE_FORMAT(order_date, '%Y-%m'))) 
        / NULLIF(LAG(SUM(sales)) OVER (ORDER BY DATE_FORMAT(order_date, '%Y-%m')), 0) * 100, 
        2
    ) AS mom_growth_percent
FROM ecommerce_sales_data
GROUP BY yearmonth
ORDER BY yearmonth;




