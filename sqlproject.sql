-- SQL PROJECT

CREATE DATABASE monday_coffee_db;
USE monday_coffee_db;
-- check if its running
SELECT * FROM city LIMIT 6;

-- Activity : 1 
-- create tables for customers, products, sales
SHOW CREATE TABLE customers;
DESCRIBE customers;

SHOW CREATE TABLE products;
DESCRIBE products;

SHOW CREATE TABLE sales;
DESCRIBE sales;

-- Activity : 2
-- Identify null values in dataset
SELECT * FROM customers
WHERE customer_id IS NULL
OR customer_name IS NULL
OR city_id IS NULL;

SELECT * FROM city
WHERE city_id IS NULL
OR city_name IS NULL
OR population IS NULL
OR estimated_rent IS NULL
OR city_rank IS NULL;

SELECT * FROM products
WHERE product_id IS NULL
OR product_name IS NULL
OR price IS NULL;

SELECT * FROM sales
WHERE sale_id IS NULL
OR sale_date IS NULL
OR product_id IS NULL
OR quantity IS NULL
OR customer_id IS NULL
OR total_amount IS NULL
OR rating IS NULL;

-- identify duplicates in customers table
SELECT customer_id,customer_name,city_id, COUNT(*) AS duplicates
FROM customers
GROUP BY customer_id,customer_name,city_id
HAVING COUNT(*)>1;

-- check mismatch between total amount and price*quantity
SELECT 
s.sale_id,
s.quantity,
s.total_amount AS recorded_total,
p.product_name,
p.price AS unit_price,
(p.price*s.quantity) AS calculated_total,
(s.total_amount - (p.price*s.quantity)) AS difference
FROM sales s
JOIN products p ON s.product_id = p.product_id
WHERE s.total_amount <> (p.price*s.quantity);

-- Activity : 3
-- comprehensive sales report, need to combine all 4 tables

SELECT 
c.city_name,
cu.customer_name,
p.product_name,
p.price AS unit_price,
s.sale_id,
s.total_amount,
s.sale_date,
s.quantity
FROM sales s
JOIN customers cu ON s.customer_id = cu.customer_id
JOIN products p ON s.product_id = p.product_id
JOIN city c ON cu.city_id = c.city_id
ORDER BY sale_date DESC;

-- Activity : 4
-- a) total sales per city
SELECT 
c.city_name,
SUM(s.total_amount) AS total_revenue,
COUNT(s.sale_id) AS total_orders,
ROUND(AVG(s.total_amount),2) AS avg_order
FROM sales s
JOIN customers cu ON s.customer_id=cu.customer_id
JOIN city c ON cu.city_id = c.city_id
GROUP BY c.city_name
ORDER BY total_revenue DESC;

-- b) total transactions per city
SELECT
c.city_name,
COUNT(s.sale_id) AS transactions
FROM sales s
JOIN customers cu ON s.customer_id = cu.customer_id
JOIN city c ON cu.city_id = c.city_id
GROUP BY c.city_name
ORDER BY transactions DESC;

-- c) unique customers are there in each city
SELECT
c.city_name,
COUNT(DISTINCT cu.customer_id) AS unique_customers
FROM customers cu
JOIN city c ON cu.city_id= c.city_id
GROUP BY c.city_name
ORDER BY unique_customers;

--  d) average order value per city
SELECT
c.city_name,
COUNT(s.sale_id) AS total_orders,
SUM(s.total_amount) AS total_revenue,
ROUND(SUM(s.total_amount)/COUNT(s.sale_id) ,2) AS avg_order
FROM sales s
JOIN customers cu ON s.customer_id = cu.customer_id
JOIN city c ON cu.city_id = c.city_id
GROUP BY c.city_name
ORDER BY avg_order DESC;

-- e) demand for each product in different cities
SELECT 
c.city_name,
p.product_name,
SUM(s.quantity) AS total_quantity
FROM sales s
JOIN products p ON s.product_id = p.product_id
JOIN customers cu ON s.customer_id = cu.customer_id
JOIN city c ON cu.city_id = c.city_id
GROUP BY c.city_name ,p.product_name
ORDER BY total_quantity,c.city_name DESC;

-- f) monthly sales trend
SELECT
YEAR(s.sale_date) AS sales_of_year,
MONTHNAME(s.sale_date) AS sales_month,
SUM(s.total_amount) AS total_revenue
FROM sales s
GROUP BY sales_of_year, MONTHNAME(s.sale_date),sales_month
ORDER BY sales_of_year, MONTHNAME(s.sale_date);

-- g) the average product rating per city based on customer purchases

SELECT
c.city_name,
p.product_name,
AVG(s.rating) AS avg_product_rating
FROM sales s
JOIN products p ON s.product_id = p.product_id
JOIN customers cu ON s.customer_id = cu.customer_id
JOIN city c ON cu.city_id = c.city_id 
GROUP BY c.city_name, p.product_name
ORDER BY avg_product_rating DESC;

-- Activity : 5 
-- a) identify the top 3 cities based on sales, unique customers, and order count
SELECT
c.city_name,
SUM(s.total_amount) AS total_revenue,
COUNT(DISTINCT s.customer_id) AS unique_customers,
COUNT(s.sale_id) AS order_count
FROM sales s
JOIN customers cu ON s.customer_id = cu.customer_id
JOIN city c ON cu.city_id = c.city_id
GROUP BY c.city_name
ORDER BY total_revenue DESC
LIMIT 3;

-- b) Recommendations
-- Expand stores in top cities

-- Improve marketing in low-performing cities

-- Focus on best-selling coffee products




