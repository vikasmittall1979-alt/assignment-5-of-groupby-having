DROP DATABASE IF EXISTS groupby_exercise;
CREATE DATABASE groupby_exercise;
USE groupby_exercise;

CREATE TABLE sales (
order_id INT PRIMARY KEY,
order_date DATE,
region VARCHAR(20),
category VARCHAR(20),
salesperson VARCHAR(20),
quantity INT,
amount DECIMAL(10,2)
);

INSERT INTO sales (order_id, order_date, region, category, salesperson, quantity, amount) VALUES
(1, '2026-02-01', 'North', 'Laptop', 'Amit', 2, 120000),
(2, '2026-02-01', 'South', 'Mobile', 'Priya', 3, 90000),
(3, '2026-02-02', 'North', 'Mobile', 'Neha', 1, 30000),
(4, '2026-02-02', 'East', 'Laptop', 'Ravi', 1, 60000),
(5, '2026-02-03', 'West', 'Tablet', 'Amit', 2, 50000),
(6, '2026-02-03', 'South', 'Laptop', 'Priya', 1, 65000),
(7, '2026-02-04', 'North', 'Tablet', 'Neha', 3, 75000),
(8, '2026-02-04', 'East', 'Mobile', 'Ravi', 2, 60000),
(9, '2026-02-05', 'West', 'Laptop', 'Amit', 1, 70000),
(10, '2026-02-05', 'North', 'Laptop', 'Neha', 1, 65000),
(11, '2026-02-06', 'South', 'Tablet', 'Priya', 2, 50000),
(12, '2026-02-06', 'East', 'Tablet', 'Ravi', 1, 25000),
(13, '2026-02-07', 'West', 'Mobile', 'Amit', 3, 90000),
(14, '2026-02-07', 'North', 'Mobile', 'Neha', 2, 60000),
(15, '2026-02-08', 'South', 'Mobile', 'Priya', 1, 30000),
(16, '2026-02-08', 'East', 'Laptop', 'Ravi', 2, 130000),
(17, '2026-02-09', 'West', 'Tablet', 'Amit', 1, 25000),
(18, '2026-02-09', 'North', 'Laptop', 'Neha', 2, 130000),
(19, '2026-02-10', 'South', 'Laptop', 'Priya', 2, 130000),
(20, '2026-02-10', 'East', 'Mobile', 'Ravi', 3, 90000),
(21, '2026-02-11', 'West', 'Mobile', 'Amit', 1, 30000),
(22, '2026-02-11', 'North', 'Tablet', 'Neha', 2, 50000),
(23, '2026-02-12', 'South', 'Tablet', 'Priya', 3, 75000),
(24, '2026-02-12', 'East', 'Tablet', 'Ravi', 2, 50000);

-- (1)
select region ,count(*) as total_orders
from sales
group by region;

-- (2)
select category ,sum(quantity) as total_quantity
from sales
group by category;

-- (3)
select salesperson,avg(amount) as avg_amount
from sales
group by salesperson;

-- (4)
select region,count(*) as total_orders
from sales
group by region
having count(*)>5;

-- (5)
select region,category,sum(amount) as total_revenue
from sales
group by region,category;

-- (6)
select salesperson,avg(amount) as avg_amount
from sales
group by salesperson
order by avg_amount desc
limit 1;

-- (7)
select region,salesperson,sum(quantity) as total_quantity
from sales
group by salesperson ,region;

-- (8)
select category,sum(amount) as total_revenue
from sales
group by category
having sum(amount)>100000;

-- (9)
select salesperson,sum(amount) as total_quantity
from sales
group by salesperson
having sum(quantity)>10;

-- (10)
select order_date ,sum(amount) as total_revenue
from sales
group by order_date;

-- (11)
select category ,avg(quantity) as avg_quantity
from sales
group by category;

-- (12)
select region,count(*) as total_orders
from sales
group by region;



