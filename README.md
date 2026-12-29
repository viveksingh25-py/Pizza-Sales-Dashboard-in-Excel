# Pizza Sales Dashboard in Excel

An interactive Excel dashboard that analyzes pizza sales performance across revenue, orders, products, categories, sizes, days, and peak hours.

![Pizza Sales Dashboard](./Snapshot%20of%20the%20Dashboard.png)

## Dashboard Highlights

- **Total revenue:** $817,860
- **Total orders:** 21,350
- **Total pizzas sold:** 49,574
- **Average order value:** $38.31
- **Average pizzas per order:** 2.32
- Highest order volumes occur on Fridays and Saturdays
- Highest ordering activity occurs between 12 PM and 2 PM
- Large-size pizzas contribute the largest share of sales
- Classic pizzas lead in total pizzas sold

## Dashboard Features

- KPI cards for revenue, orders, pizzas sold, average order value, and pizzas per order
- Daily and hourly order trend charts
- Sales distribution by pizza category and pizza size
- Pizzas sold by category
- Top five best-selling and bottom five lowest-selling pizzas
- Timeline slicer to filter the dashboard by date

## Repository Files

| File | Description |
|---|---|
| [Pizza Sales DashBoard.xlsx](./Pizza%20Sales%20DashBoard.xlsx) | Interactive Excel dashboard and pivot analysis |
| [pizza_sales.csv](./pizza_sales.csv) | Raw pizza sales transaction data |
| [Snapshot of the Dashboard.png](./Snapshot%20of%20the%20Dashboard.png) | Dashboard preview image |
| [SQLQuery1_Pizza_sales.sql](./SQLQuery1_Pizza_sales.sql) | SQL Server / T-SQL analysis queries |
| [pizza_sales.sql](./pizza_sales.sql) | MySQL analysis queries |
| [PIZZA SALES SQL QUERIES.docx](./PIZZA%20SALES%20SQL%20QUERIES.docx) | SQL query reference document |
| [Pizza Background.jpg](./Pizza%20Background.jpg) | Dashboard background image |
| [Pizza Background.pptx](./Pizza%20Background.pptx) | Editable source for the dashboard background |

## Dataset Fields

The CSV dataset contains the following fields:

- `pizza_id`
- `order_id`
- `pizza_name_id`
- `quantity`
- `order_date`
- `order_time`
- `unit_price`
- `total_price`
- `pizza_size`
- `pizza_category`
- `pizza_ingredients`
- `pizza_name`

## SQL Analysis

The SQL files include queries for:

1. Total revenue
2. Average order value
3. Total pizzas sold
4. Total distinct orders
5. Average pizzas per order
6. Daily and hourly order trends
7. Sales percentage by category and size
8. Pizzas sold by category
9. Best-selling and lowest-selling pizzas

Choose the SQL file that matches your database:

- **SQL Server:** `SQLQuery1_Pizza_sales.sql`
- **MySQL:** `pizza_sales.sql`

Before running MySQL queries, create and select the database:

```sql
CREATE DATABASE pizza_db;
USE pizza_db;
```

Import `pizza_sales.csv` into a table named `pizza_sales`, then execute the queries.

## How to Use

1. Download or clone this repository.
2. Open `Pizza Sales DashBoard.xlsx` in Microsoft Excel.
3. Enable editing if prompted.
4. Use the date timeline slicer and dashboard filters to explore the data.
5. Refresh pivot tables/data connections if the source data is changed.

## Tools Used

- Microsoft Excel
- Pivot Tables and Charts
- Excel Slicers
- Microsoft SQL Server / T-SQL
- MySQL

## Author

**Vivek Singh**

