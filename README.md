
# 🛒 E-Commerce Sales Analysis (MySQL Project)

## 📌 Project Overview
This SQL project analyzes an E-Commerce sales dataset to uncover trends, customer behavior, and product performance.  
Using MySQL, multiple business questions are answered — ranging from simple descriptive analysis to advanced performance metrics like **Year-over-Year growth** and **Customer Lifetime Value**.

---

## 📊 Dataset Description
**Table:** `ecommerce_sales_data`  
**Columns:**
- `row_id` – Row number
- `order_id` – Unique order identifier
- `order_date` – Order placement date
- `ship_date` – Shipping date
- `ship_mode` – Shipping method
- `customer_id` – Unique customer ID
- `customer_name` – Name of the customer
- `segment` – Market segment
- `country`, `city`, `state`, `postal_code`, `region` – Location details
- `product_id`, `category`, `sub_category`, `product_name` – Product details
- `sales` – Sales amount
- `quantity` – Number of units sold
- `discount` – Discount applied
- `profit` – Profit from the order

---

## 🛠 Tools Used
- **Database:** MySQL 8.0
- **SQL Functions:** `COUNT`, `SUM`, `AVG`, `MAX`, `DISTINCT`, `DATE_FORMAT`, `ROUND`
- **Window Functions:** `LAG`, `RANK`, `DENSE_RANK`


---

## 📂 Business Questions Solved

### 🟢 Easy Level
1. Who is the most recent customer (based on last order date)?
2. Which countries have the most orders?
3. Top 3 orders by total sales value.
4. Which city generated the highest total revenue?
5. Who is the best customer (highest total spend)?
6. Find all customers who bought products in the **Furniture** category.

### 🟡 Medium Level
7. Top 10 most sold sub-categories by quantity.
8. List all products with sales higher than the average product sales.
9. Customer spending on each category.
10. Most popular sub-category per region (based on total sales).
11. Find the discount range that yields the highest average profit margin.

### 🔴 Advanced Level
12. Calculate **Year-over-Year (YoY) Sales Growth**.
13. Calculate **Customer Lifetime Value (CLV)**.
14. Find products with the best **Profit-to-Sales Ratio**.
15. **Month-over-Month (MoM) Sales Trend Analysis**.

---

## ▶ How to Run
1. Import the CSV dataset into MySQL:
   ```sql
   LOAD DATA INFILE 'path_to_csv/ecommerce_sales_data.csv'
   INTO TABLE ecommerce_sales_data
   FIELDS TERMINATED BY ','
   ENCLOSED BY '"'
   LINES TERMINATED BY '\n'
   IGNORE 1 ROWS;
   
   ---
   
  ##📎 Dataset Source
Ecommerce_sale_data file attached in repository
---

## Author: Jaya Bijore
Aspiring Data Analyst | SQL | Power BI | Python
