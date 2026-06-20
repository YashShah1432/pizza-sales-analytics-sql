CREATE database IF NOT EXISTS PIZZAS;
USE PIZZAS;

SELECT * FROM PIZZA_TYPES;
SELECT * FROM PIZZAS;
SELECT * FROM ORDER_DETAILS;
SELECT * FROM ORDERS;

-- 1. Retrieve the total number of orders placed.
select count(distinct order_id) as total_orders from orders;

-- 2. Calculate the total revenue generated from pizza sales.
select concat("$ ", (round(sum(od.quantity * p.price),2))) as total_revenue from pizzas p
join order_details od
on p.pizza_id = od.pizza_id;

-- 3. Identify the highest-priced pizza.
select pt.name, p.price from pizza_types pt
join pizzas p
on pt.pizza_type_id = p.pizza_type_id
where price = (select max(price) from pizzas);

-- 4. Identify the most common pizza size ordered.
SELECT p.size, SUM(od.quantity) AS total_quantity
FROM pizzas p
JOIN order_details od
ON p.pizza_id = od.pizza_id
GROUP BY p.size
ORDER BY total_quantity DESC;

-- 5. List the top 5 most ordered pizza types along with their quantities.
select pt.name, sum(od.quantity) as quantity from pizza_types pt
join pizzas p 
on pt.pizza_type_id = p.pizza_type_id
join order_details od
on p.pizza_id = od.pizza_id
group by pt.name
order by sum(od.quantity) desc
limit 5;

-- 6. Join the necessary tables to find the total quantity of each pizza category ordered.
select pt.category, sum(od.quantity) as total_quantity from pizza_types pt
join pizzas p 
on pt.pizza_type_id = p.pizza_type_id
join order_details od
on p.pizza_id = od.pizza_id
group by pt.category;

-- 7. Determine the distribution of orders by hour of the day.
select hour(time) as order_hour, count(order_id) as total_orders from orders
group by hour(time)
order by hour(time);

-- 8. Join relevant tables to find the category-wise distribution of pizzas.
select category, count(name) from pizza_types
group by category;

-- 9. Group the orders by date and calculate the average number of pizzas ordered per day.
SELECT ROUND(AVG(daily_orders),2) AS avg_pizzas_per_day
FROM (
    SELECT o.date, SUM(od.quantity) AS daily_orders
    FROM orders o
    JOIN order_details od
    ON o.order_id = od.order_id
    GROUP BY o.date
) t;


-- 10. Determine the top 3 most ordered pizza types based on revenue.
select pt.name, concat("$ ", round(sum(p.price * od.quantity),2)) as revenue from pizza_types pt
join pizzas p
on pt.pizza_type_id = p.pizza_type_id
join order_details od
on p.pizza_id = od.pizza_id
group by pt.name
order by sum(p.price * od.quantity) desc
limit 3;

-- 11. Calculate the percentage contribution of each pizza type to total revenue.
SELECT pt.name,
       ROUND(
           SUM(p.price * od.quantity) * 100 /
           (SELECT SUM(p2.price * od2.quantity)
            FROM pizzas p2
            JOIN order_details od2
            ON p2.pizza_id = od2.pizza_id),
       2) AS revenue_percentage
FROM pizza_types pt
JOIN pizzas p
ON pt.pizza_type_id = p.pizza_type_id
JOIN order_details od
ON p.pizza_id = od.pizza_id
GROUP BY pt.name
ORDER BY revenue_percentage DESC;

-- 12. Analyze the cumulative revenue generated over time.
SELECT
    t.order_date,
    t.revenue,
    SUM(t.revenue) OVER (ORDER BY t.order_date) AS cumulative_revenue
FROM (
    SELECT
        o.date AS order_date,
        ROUND(SUM(p.price * od.quantity),2) AS revenue
    FROM orders o
    JOIN order_details od
        ON o.order_id = od.order_id
    JOIN pizzas p
        ON od.pizza_id = p.pizza_id
    GROUP BY o.date
) AS t;

-- 13. Determine the top 3 most ordered pizza types based on revenue for each pizza category.
WITH pizza_revenue AS (
    SELECT pt.category,
           pt.name,
           SUM(p.price * od.quantity) AS revenue,
           RANK() OVER(
               PARTITION BY pt.category
               ORDER BY SUM(p.price * od.quantity) DESC
           ) AS rn
    FROM pizza_types pt
    JOIN pizzas p
    ON pt.pizza_type_id = p.pizza_type_id
    JOIN order_details od
    ON p.pizza_id = od.pizza_id
    GROUP BY pt.category, pt.name
)
SELECT category,
       name,
       ROUND(revenue,2) AS revenue
FROM pizza_revenue
WHERE rn <= 3
ORDER BY category, revenue DESC;