-- Q10. Window functions - Rank, dense_rank, lead and lag
-- a) Using customers and orders tables, rank the customers based on their order
-- frequency

CREATE DATABASE bank;
USE bank;

CREATE TABLE Customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(100)
);
INSERT INTO Customers VALUES
(1, 'John'),
(2, 'Emma'),
(3, 'Liam'),
(4, 'Sophia');

CREATE TABLE Orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    order_date DATE,
    FOREIGN KEY (customer_id) REFERENCES Customers(customer_id)
);

INSERT INTO Orders VALUES
(101, 1, '2024-01-10'),
(102, 1, '2024-02-14'),
(103, 2, '2024-01-11'),
(104, 3, '2024-03-09'),
(105, 3, '2024-03-15'),
(106, 3, '2024-03-20'),
(107, 4, '2024-01-12');

SELECT 
    c.customer_id,
    c.customer_name,
    COUNT(o.order_id) AS total_orders,
    RANK() OVER (ORDER BY COUNT(o.order_id) DESC) AS rank_order,
    DENSE_RANK() OVER (ORDER BY COUNT(o.order_id) DESC) AS dense_rank_order
FROM Customers c
LEFT JOIN Orders o
    ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.customer_name
ORDER BY total_orders DESC;


-- b) Calculate year wise, month name wise count of orders and year over year (YoY)
-- percentage change. Format the YoY values in no decimals and show in % sign.
-- Table: Orders


SELECT 
    YEAR(order_date) AS order_year,
    MONTHNAME(order_date) AS order_month,
    COUNT(order_id) AS monthly_order_count,

    LAG(COUNT(order_id)) 
        OVER (PARTITION BY MONTH(order_date) ORDER BY YEAR(order_date)) AS prev_year_orders,

    CONCAT(
        ROUND(
            ( (COUNT(order_id) - 
                LAG(COUNT(order_id)) OVER (PARTITION BY MONTH(order_date) ORDER BY YEAR(order_date)) )
              /
                LAG(COUNT(order_id)) OVER (PARTITION BY MONTH(order_date) ORDER BY YEAR(order_date))
            ) * 100
        , 0), '%'
    ) AS YoY_Percentage_Change

FROM Orders
GROUP BY YEAR(order_date), MONTH(order_date), MONTHNAME(order_date)
ORDER BY MONTH(order_date), YEAR(order_date);

