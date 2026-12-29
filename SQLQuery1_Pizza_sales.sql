SELECT * FROM pizza_sales

-- 1. Total Revenue-- 
select sum(total_price) as Total_Revenue from pizza_sales

-- 2. Average order value
select sum(total_price) /count(DISTINCT order_id) as Avg_Order_value from pizza_sales

-- 3. Total Pizzas Sold
select sum(quantity) as Total_pzzas_sold from pizza_sales

-- 4. Total Order
select count(distinct order_id) as Total_order from pizza_sales


-- 5. Avg Pizza Per order
select cast(sum(quantity) as decimal(10,2)) /  cast(count(distinct order_id)
as decimal(10,2)) as Avg_Pizzas_Per_order  from pizza_sales


-- Charts Requirment :

-- 1. Daily Trend 
SELECT DATENAME(DW, order_date) AS order_day,
       COUNT(DISTINCT order_id) AS total_orders
FROM pizza_sales
GROUP BY DATENAME(DW, order_date)

-- 2. Hourly Trend
SELECT DATEPART(HOUR, order_time) AS order_hour,
       COUNT(DISTINCT order_id) AS total_orders
FROM pizza_sales
GROUP BY DATEPART(HOUR, order_time)
ORDER BY DATEPART(HOUR, order_time)

-- 3. Percentage of Sales by Category
select pizza_category, sum(total_price) as Total_Sales, sum(total_price) * 100/ (select sum(total_price) 
from pizza_sales) as PCT
from pizza_sales
group by pizza_category

-- 4. Percentage of Sales by Size
select pizza_size,Cast(sum(total_price)as decimal(10,2))as Total_Sales, cast(sum(total_price) * 100/ (select sum(total_price) from pizza_sales)as decimal(10,2)) as PCT
from pizza_sales
group by pizza_size
order by Total_Sales DESC

-- 5. Total Pizza Sold by Category
select pizza_category, sum(quantity)as Total_Pizzas_Sold
from pizza_sales
group by pizza_category

-- 6. Top 5 Best Sellers by Total Pizza Sold
SELECT TOP 5 pizza_name,
       SUM(quantity) AS total_quantity
FROM pizza_sales
GROUP BY pizza_name
ORDER BY SUM(quantity) ASC

-- 6. Top 5 Worst Sellers by Total Pizza Sold
SELECT TOP 5 pizza_name,
       SUM(quantity) AS total_quantity
FROM pizza_sales
GROUP BY pizza_name
ORDER BY SUM(quantity) DESC