CREATE TABLE orders (
order_id INT,
customer VARCHAR(20),
region VARCHAR(10),
amount INT
);

INSERT INTO orders (order_id, customer, region, amount) VALUES
(1, 'C1', 'North', 500),
(2, 'C2', 'North', 700),
(3, 'C3', 'North', 700),
(4, 'C4', 'South', 300),
(5, 'C5', 'South', 600),
(6, 'C6', 'South', 900),
(7, 'C7', 'East', 400),
(8, 'C8', 'East', 400),
(9, 'C9', 'West', 800),
(10, 'C10', 'West', 1000);

-- 1. Find the total order amount.
SELECT SUM(amount) AS total_order_amount
FROM orders;

-- 2. Find the average order amount.
SELECT AVG(amount) AS average_order_amount
FROM orders;

-- 3. Find the minimum and maximum order amount.
SELECT MIN(amount) AS Minimum_average_value , MAX(amount) AS Maximum_average_value
FROM orders;

-- 4. Find the total number of orders.
SELECT COUNT(order_id) AS total_orders
FROM orders;

-- 5. Find the total order amount per region.
SELECT region,sum(amount) AS total_orders
FROM orders
GROUP BY region;

-- 6. Find the average order amount per region.
SELECT reion,AVG(amount) AS total_average
FROM orders
GROUP BY region;

-- 7. Find the number of orders per region.
SELECT region,COUNT(order_id) AS total_orders
FROM orders
GROUP BY region;

-- 8. Find the minimum order amount per region.
SELECT MIN(amount) AS total_orders,region 
FROM orders
GROUP BY region;

-- 9. Find the maximum order amount per region.
SELECT MAX(amount) AS total_orders,region 
FROM orders
GROUP BY region;

-- 10. Assign ROW_NUMBER to orders based on amount (ascending).
SELECT amount,
ROW_NUMBER()OVER(ORDER BY amount)
FROM orders;

-- 11. Assign RANK to orders based on amount (descending).
SELECT amount,
RANK()OVER(ORDER BY amount DESC) 
FROM orders;

-- 12. Assign DENSE_RANK to orders based on amount (descending).
SELECT amount,
DENSE_RANK()OVER(ORDER BY amount DESC) 
FROM orders;

-- 13. Assign ROW_NUMBER per region ordered by amount (ascending).
SELECT region,amount,
ROW_NUMBER()OVER(partition by region ORDER BY amount ) 
FROM orders;

-- 14. Assign RANK per region ordered by amount (descending).
SELECT region,amount,
RANK()OVER(partition by region ORDER BY amount DESC) 
FROM orders;

-- 15. Assign DENSE_RANK per region ordered by amount (descending).
SELECT region,amount,
DENSE_RANK()OVER(partition by region ORDER BY amount DESC) 
FROM orders;
