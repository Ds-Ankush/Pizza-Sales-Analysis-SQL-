# 🍕 Pizza Sales Analysis using MySQL

![MySQL](https://img.shields.io/badge/Database-MySQL-4479A1?logo=mysql&logoColor=white)
![SQL](https://img.shields.io/badge/Language-SQL-blue)
![Status](https://img.shields.io/badge/Project-Completed-brightgreen)

## 📌 Project Overview

This project analyzes a pizza sales database using MySQL to answer real-world business questions. The analysis focuses on revenue, order trends, product performance, and category-wise insights using SQL.

---

## 🎯 Objectives

- Calculate sales and revenue metrics.
- Analyze customer ordering patterns.
- Identify best-selling pizzas.
- Compare pizza categories.
- Apply advanced SQL concepts to solve business problems.

---

## 🛠 Tools Used

- MySQL Workbench
- SQL

---

## 📂 Database Tables

- Orders
- Order_Details
- Pizzas
- Pizza_Types

---

# 📊 Business Questions & Solutions

## Q1. Retrieve the Total Number of Orders Placed

### SQL Query

```sql
SELECT COUNT(*) AS Total_Orders
FROM orders;
```

### Output

![Q1](Screenshots/q1_total_orders.png)

---

## Q2. Calculate the Total Revenue Generated from Pizza Sales

### SQL Query

```sql
SELECT
ROUND(SUM(P.price * Q.quantity),2) AS Total_Revenue
FROM pizzas AS P
JOIN order_details AS Q
ON P.pizza_id = Q.pizza_id;
```

### Output

![Q2](Screenshots/q2_total_revenue.png)

---

## Q3. Identify the Highest-Priced Pizza

### SQL Query

```sql
SELECT
T.name AS Expensive_Pizza,
P.price AS Price
FROM pizzas AS P
JOIN pizza_types AS T
ON P.pizza_type_id = T.pizza_type_id
ORDER BY P.price DESC
LIMIT 1;
```

### Output

![Q3](Screenshots/q3_highest_priced_pizza.png)

---

## Q4. Identify the Most Common Pizza Size Ordered

### SQL Query

```sql
SELECT
P.size AS Pizza_Sizes,
COUNT(O.quantity) AS Total_Orders
FROM pizzas AS P
JOIN order_details AS O
ON P.pizza_id = O.pizza_id
GROUP BY P.size
ORDER BY Total_Orders DESC;
```

### Output

![Q4](Screenshots/q4_common_pizza_size.png)

---

## Q5. List the Top 5 Most Ordered Pizza Types Along with Their Quantities

### SQL Query

```sql
SELECT
P.name AS Pizza_Name,
SUM(Q.quantity) AS Total_Quantity
FROM pizza_types AS P
JOIN pizzas AS S
ON P.pizza_type_id = S.pizza_type_id
JOIN order_details AS Q
ON S.pizza_id = Q.pizza_id
GROUP BY P.name
ORDER BY Total_Quantity DESC
LIMIT 5;
```

### Output

![Q5](Screenshots/q5_top5_pizzas.png)

---

## Q6. Find the Total Quantity of Each Pizza Category Ordered

### SQL Query

```sql
SELECT
T.category,
SUM(O.quantity) AS Total_Quantity
FROM pizza_types AS T
JOIN pizzas AS P
ON P.pizza_type_id = T.pizza_type_id
JOIN order_details AS O
ON P.pizza_id = O.pizza_id
GROUP BY T.category;
```

### Output

![Q6](Screenshots/q6_category_quantity.png)

---

## Q7. Determine the Distribution of Orders by Hour of the Day

### SQL Query

```sql
SELECT
HOUR(order_time) AS Hour,
COUNT(order_id) AS Total_Orders
FROM orders
GROUP BY Hour;
```

### Output

![Q7](Screenshots/q7_orders_by_hour.png)

---

## Q8. Find the Category-wise Distribution of Pizzas

### SQL Query

```sql
SELECT
Category,
COUNT(name) AS Pizza_Count
FROM pizza_types
GROUP BY Category;
```

### Output

![Q8](Screenshots/q8_category_distribution.png)

---

## Q9. Calculate the Average Number of Pizzas Ordered Per Day

### SQL Query

```sql
SELECT
ROUND(AVG(quantity),0) AS Average_Pizza_Order_Per_Day
FROM
(
SELECT
O.order_date,
SUM(Q.quantity) AS quantity
FROM orders AS O
JOIN order_details AS Q
ON O.order_id = Q.order_id
GROUP BY O.order_date
) AS TB;
```

### Output

![Q9](Screenshots/q9_average_orders_per_day.png)

---

## Q10. Determine the Top 3 Pizza Types Based on Revenue

### SQL Query

```sql
SELECT
T.name,
SUM(O.quantity * P.price) AS Revenue
FROM pizza_types AS T
JOIN pizzas AS P
ON T.pizza_type_id = P.pizza_type_id
JOIN order_details AS O
ON O.pizza_id = P.pizza_id
GROUP BY T.name
ORDER BY Revenue DESC
LIMIT 3;
```

### Output

![Q10](Screenshots/q10_top3_revenue.png)

---

## Q11. Calculate the Percentage Contribution of Each Pizza Category to Total Revenue

### SQL Query

```sql
SELECT
T.category,
ROUND(
SUM(quantity * price) /
(
SELECT
SUM(P.price * Q.quantity)
FROM pizzas AS P
JOIN order_details AS Q
ON P.pizza_id = Q.pizza_id
) * 100,2
) AS Total_Revenue
FROM pizza_types AS T
JOIN pizzas AS P
ON T.pizza_type_id = P.pizza_type_id
JOIN order_details AS O
ON O.pizza_id = P.pizza_id
GROUP BY T.category;
```

### Output

![Q11](Screenshots/q11_category_revenue_percentage.png)

---

## Q12. Analyze the Cumulative Revenue Generated Over Time

### SQL Query

```sql
SELECT
order_date,
SUM(Revenue) OVER(ORDER BY order_date) AS Cumulative_Revenue
FROM
(
SELECT
O.order_date,
ROUND(SUM(Q.quantity * P.price),0) AS Revenue
FROM orders AS O
JOIN order_details AS Q
ON Q.order_id = O.order_id
JOIN pizzas AS P
ON P.pizza_id = Q.pizza_id
GROUP BY O.order_date
) AS Sales;
```

### Output

![Q12](Screenshots/q12_cumulative_revenue.png)

---

## Q13. Determine the Top 3 Pizza Types by Revenue for Each Pizza Category

### SQL Query

```sql
SELECT Category, Name, Revenue
FROM
(
SELECT
category,
name,
revenue,
RANK() OVER(PARTITION BY category ORDER BY revenue DESC) AS Ranking
FROM
(
SELECT
T.category,
T.name,
SUM(Q.quantity * P.price) AS Revenue
FROM pizza_types AS T
JOIN pizzas AS P
ON P.pizza_type_id = T.pizza_type_id
JOIN order_details AS Q
ON P.pizza_id = Q.pizza_id
GROUP BY T.category, T.name
) AS Sales
) AS T
WHERE Ranking <= 3;
```

### Output

![Q13](Screenshots/q13_top3_each_category.png)
