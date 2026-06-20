# 🍕 Pizza Sales Analytics: Business Insights with SQL

## 📌 Project Overview

**Pizza Sales Analytics: Business Insights with SQL** is a data analysis project that explores pizza sales performance using SQL. The project focuses on extracting meaningful business insights from transactional sales data by analyzing customer ordering patterns, revenue generation, product performance, and sales trends.

Using MySQL, various SQL techniques such as joins, aggregations, subqueries, Common Table Expressions (CTEs), and window functions were applied to answer real-world business questions and support data-driven decision-making.

---

## 🎯 Objectives

- Analyze overall sales performance and revenue generation.
- Identify top-performing pizzas and categories.
- Understand customer ordering behavior.
- Discover peak ordering hours and demand patterns.
- Evaluate category-wise and size-wise sales distribution.
- Apply SQL analytical techniques to solve business problems.

---

## 🗄️ Database Structure

The database consists of four interconnected tables:

### 1. Orders
| Column Name | Description |
|------------|-------------|
| order_id | Unique order identifier |
| date | Order date |
| time | Order time |

---

### 2. Order Details
| Column Name | Description |
|------------|-------------|
| order_details_id | Unique order detail identifier |
| order_id | Associated order |
| pizza_id | Pizza ordered |
| quantity | Quantity ordered |

---

### 3. Pizzas
| Column Name | Description |
|------------|-------------|
| pizza_id | Unique pizza identifier |
| pizza_type_id | Pizza type reference |
| size | Pizza size |
| price | Pizza price |

---

### 4. Pizza Types
| Column Name | Description |
|------------|-------------|
| pizza_type_id | Unique pizza type identifier |
| name | Pizza name |
| category | Pizza category |
| ingredients | Pizza ingredients |

---

## 🔗 Database Schema

The tables are connected through primary and foreign key relationships.

![Database Schema]([images/database_schema.png](https://github.com/user-attachments/assets/6d8b3218-80ed-4e9f-a7dd-81e81b38b757))

### Relationships

- `orders.order_id` → `order_details.order_id`
- `order_details.pizza_id` → `pizzas.pizza_id`
- `pizzas.pizza_type_id` → `pizza_types.pizza_type_id`

These relationships enable complete sales analysis from order-level transactions to product-level insights.

---

## 🛠️ SQL Concepts Used

This project demonstrates practical application of:

- SELECT Statements
- Filtering and Sorting
- Aggregate Functions
- GROUP BY
- ORDER BY
- INNER JOIN
- Subqueries
- Common Table Expressions (CTEs)
- Window Functions
- Ranking Functions
- Revenue Calculations
- Percentage Analysis
- Time-Based Analysis

---

## 📊 Business Questions Solved
1. Retrieve the total number of orders placed.
2. Calculate the total revenue generated from pizza sales.
3. Identify the highest-priced pizza.
4. Identify the most common pizza size ordered.
5. List the top 5 most ordered pizza types along with their quantities.
6. Find the total quantity ordered for each pizza category.
7. Determine the distribution of orders by hour of the day.
8. Analyze category-wise pizza distribution.
9. Calculate the average number of pizzas ordered per day.
10. Determine the top 3 pizza types based on revenue.
11. Calculate the percentage contribution of each pizza type to total revenue.
12. Analyze cumulative revenue generated over time.
13. Determine the top 3 pizza types by revenue within each category.

---

## 📈 Analytical Highlights

The project investigates:

- Revenue performance across pizza varieties.
- Customer purchasing trends.
- Category contribution to overall sales.
- Peak business hours.
- Product popularity and demand.
- Revenue concentration among menu items.
- Sales performance over time.

---

## 📚 Skills Demonstrated

- Data Analysis
- SQL Query Writing
- Data Aggregation
- Business Intelligence
- Revenue Analysis
- Relational Database Modeling
- Data Exploration
- Analytical Problem Solving
- Window Functions
- CTEs and Ranking Analysis

---

## 💡 Business Value

This analysis helps stakeholders:

- Understand sales performance.
- Identify top-performing products.
- Optimize inventory planning.
- Improve menu strategy.
- Recognize peak demand periods.
- Make data-driven business decisions.

---
