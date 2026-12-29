use pizza_db;

SELECT * FROM pizza_sales;  

-- 1. Total Revenue-- 
select sum(total_price) as Total_Revenue from pizza_sales;

-- 2. Average order value
select sum(total_price) /count(DISTINCT order_id) as Avg_Order_value from pizza_sales;

-- 3. Total Pizzas Sold
select sum(quantity) as Total_pzzas_sold from pizza_sales;

-- 4. Total Order
select count(distinct order_id) as Total_order from pizza_sales;

-- 5. Avg Pizza Per order
select cast(sum(quantity) as decimal(10,2)) /  cast(count(distinct order_id)as decimal(10,2)) as Avg_Pizzas_Per_order  from pizza_sales;


-- Charts Requirment :

-- 1. Daily Trend 
SELECT DAYNAME(STR_TO_DATE(order_date, '%d/%m/%Y')) AS order_day,
       COUNT(DISTINCT order_id) AS total_orders
FROM pizza_sales
GROUP BY DAYNAME(STR_TO_DATE(order_date, '%d/%m/%Y'))
ORDER BY MIN(WEEKDAY(order_date));

-- 2. Hourly Trend
SELECT HOUR(order_time) AS order_hour,
       COUNT(DISTINCT order_id) AS total_orders
FROM pizza_sales
GROUP BY HOUR(order_time)
ORDER BY HOUR(order_time);

-- 3. Percentage of Sales by Category
select pizza_category, sum(total_price) as Total_Sales, sum(total_price) * 100/ (select sum(total_price) from pizza_sales) as perc_of_Total_Sales
from pizza_sales
group by pizza_category;

-- 4. Percentage of Sales by Size
select pizza_size,Cast(sum(total_price)as decimal(10,2))as Total_Sales, cast(sum(total_price) * 100/ (select sum(total_price) from pizza_sales)as decimal(10,2)) as PCT
from pizza_sales
group by pizza_size
order by Total_Sales;

-- 5. Total Pizza Sold by Category
select pizza_category, sum(quantity)as Total_Pizzas_Sold
from pizza_sales
group by pizza_category;

-- 6. Top 5 Best Sellers by Total Pizza Sold
SELECT pizza_name,
       SUM(quantity) AS total_quantity
FROM pizza_sales
GROUP BY pizza_name
ORDER BY total_quantity DESC
LIMIT 5;

