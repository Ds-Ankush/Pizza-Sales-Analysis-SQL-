-- Q1. Retrieve the total number of orders placed.

SELECT COUNT(*) AS Total_Orders FROM orders;

-- Q2 Calculate the total revenue generated from pizza sales.

SELECT 
    ROUND(SUM(P.price * Q.quantity),2) AS Total_Revenue
FROM
    pizzas AS P
        JOIN
    order_details AS Q ON P.pizza_id = Q.pizza_id;

-- Q3 Identify the highest-priced pizza.

SELECT 
    T.name AS Expensive_Pizza, P.price AS Price
FROM
    pizzas AS P
        JOIN
    pizza_types AS T ON P.pizza_type_id = T.pizza_type_id
ORDER BY P.price DESC
LIMIT 1;

-- Q4 Identify the most common pizza size ordered.

SELECT 
    P.size AS Pizza_Sizes, COUNT(O.Quantity) AS Total_Orders
FROM
    pizzas AS P
        JOIN
    order_details AS O ON P.pizza_id = O.pizza_id
GROUP BY P.size
ORDER BY Total_Orders DESC;

-- Q5 List the top 5 most ordered pizza types along with their quantities.

SELECT 
    P.name AS Pizza_Name, SUM(Q.quantity) AS Total_Quantity
FROM
    pizza_types AS P
        JOIN
    pizzas S ON P.Pizza_type_id = S.pizza_type_id
        JOIN
    order_details AS Q ON S.pizza_id = Q.pizza_id
GROUP BY P.name
ORDER BY Total_Quantity DESC
LIMIT 5;

-- Q6 Join the necessary tables to find the total quantity of each pizza category ordered.

SELECT 
    T.Category, SUM(O.Quantity) AS Total_Quantity
FROM
    pizza_types AS T
        JOIN
    pizzas AS P ON P.pizza_type_id = T.pizza_type_id
        JOIN
    order_details AS O ON P.pizza_id = O.pizza_id
GROUP BY T.category;

-- Q7 Determine the distribution of orders by hour of the day.

SELECT 
    HOUR(order_time) AS Hour, COUNT(order_id) AS Total_Orders
FROM
    orders
GROUP BY Hour;

-- Q8 Join relevant tables to find the category-wise distribution of pizzas.

SELECT 
    Category, COUNT(name) AS Pizza_Count
FROM
    pizza_types
GROUP BY category;

-- Q9 Group the orders by date and calculate the average number of pizzas ordered per day.

SELECT 
    ROUND(AVG(quantity), 0) AS Average_Pizza_Order_Per_Day
FROM
    (SELECT 
        O.Order_date, SUM(Q.quantity) AS quantity
    FROM
        orders AS O
    JOIN order_details AS Q ON O.order_id = Q.order_id
    GROUP BY O.order_date) AS TB;
    
-- Q10 Determine the top 3 most ordered pizza types based on revenue.

SELECT 
    T.Name, SUM(O.quantity * P.price) AS Revenue
FROM
    pizza_types AS T
        JOIN
    pizzas AS P ON T.pizza_type_id = P.pizza_type_id
        JOIN
    order_details AS O ON O.pizza_id = P.pizza_id
GROUP BY T.name
ORDER BY Revenue DESC
LIMIT 3;

-- Q11 Calculate the percentage contribution of each pizza category to total revenue.

SELECT 
    T.Category,
    ROUND(SUM(quantity * price) / (SELECT 
                    ROUND(SUM(P.price * Q.quantity), 2) AS Total_Revenue
                FROM
                    pizzas AS P
                        JOIN
                    order_details AS Q ON P.pizza_id = Q.pizza_id) * 100,
            2) AS Total_Revenue
FROM
    pizza_types AS T
        JOIN
    pizzas AS P ON T.pizza_type_id = P.pizza_type_id
        JOIN
    order_details AS O ON O.pizza_id = P.pizza_id
GROUP BY T.category;

-- Q12 Analyze the cumulative revenue generated over time.

SELECT
	Order_date,
    SUM(Revenue) OVER(ORDER BY order_date) AS Cumulative_revenue 
FROM
	(SELECT 
		O.order_date ,
			ROUND(SUM(Q.quantity * P.price),0) AS Revenue 
		FROM 
			orders AS O 
				JOIN 
			order_details AS Q ON Q.order_id = O.order_id 
				JOIN 
			pizzas AS P ON P.pizza_id = Q.pizza_id 
	GROUP BY O.order_date) 
AS sales;

-- Q13 Determine the top 3 most ordered pizza types based on revenue for each pizza category.

SELECT Category , Name , Revenue FROM
(SELECT category , name , revenue ,
RANK() OVER(PARTITION BY category ORDER BY revenue DESC) AS ranking 
FROM
(SELECT T.Category , T.Name ,
SUM(Q.quantity * P.price) AS Revenue 
FROM pizza_types AS T JOIN pizzas AS P 
ON P.pizza_type_id = T.pizza_type_id 
JOIN order_details AS Q 
ON P.pizza_id = Q.pizza_id 
GROUP BY T.category , T.name) AS Sales) AS t
WHERE ranking <= 3;
