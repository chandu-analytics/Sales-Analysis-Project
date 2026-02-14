CREATE DATABASE sales_project;
USE sales_project;
CREATE TABLE sales (
    order_id INT,
    order_date DATE,
    customer_name VARCHAR(100),
    product_name VARCHAR(100),
    region VARCHAR(50),
    quantity INT,
    price DECIMAL(10,2)
);
INSERT INTO sales VALUES
(1, '2024-01-05', 'Amit', 'Laptop', 'North', 1, 50000),
(2, '2024-01-07', 'Riya', 'Mouse', 'South', 2, 500),
(3, '2024-01-10', 'John', 'Keyboard', 'West', 1, 1500),
(4, '2024-02-01', 'Amit', 'Monitor', 'North', 1, 12000),
(5, '2024-02-05', 'Sara', 'Laptop', 'East', 1, 52000),
(6, '2024-02-10', 'Riya', 'Keyboard', 'South', 3, 1400),
(7, '2024-03-02', 'John', 'Mouse', 'West', 2, 550),
(8, '2024-03-05', 'Amit', 'Laptop', 'North', 1, 51000);
SELECT * FROM sales;
SELECT SUM(quantity * price) AS total_revenue
FROM sales;
SELECT 
    DATE_FORMAT(order_date, '%Y-%m') AS month,
    SUM(quantity * price) AS monthly_revenue
FROM sales
GROUP BY month
ORDER BY month;
SELECT 
    customer_name,
    SUM(quantity * price) AS total_spent
FROM sales
GROUP BY customer_name
ORDER BY total_spent DESC
LIMIT 5;
SELECT 
    product_name,
    SUM(quantity * price) AS product_revenue
FROM sales
GROUP BY product_name
ORDER BY product_revenue DESC
LIMIT 5;
SELECT 
    region,
    SUM(quantity * price) AS regional_revenue
FROM sales
GROUP BY region
ORDER BY regional_revenue DESC;
SELECT 
    AVG(quantity * price) AS avg_order_value
FROM sales;








