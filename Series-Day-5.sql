-- Q5. JOINS 
-- a). List the top 5 countries (by order count) that Classic Models ships to. (Use the Customers and Orders tables)

create database cust;
use cust;

CREATE TABLE Custom1 (
  customer_id INT AUTO_INCREMENT PRIMARY KEY,
  first_name VARCHAR(50) NOT NULL,
  last_name VARCHAR(50) NOT NULL,
  email VARCHAR(255) UNIQUE,
  phone_number VARCHAR(20),
  country VARCHAR(50)
);

INSERT INTO Custom1 (first_name, last_name, email, phone_number, country)
VALUES
  ('John', 'Doe', 'john.doe@example.com', '123-456-7890', 'USA'),
  ('Jane', 'Smith', 'jane.smith@example.com', '987-654-3210', 'Canada'),
  ('Bob', 'Johnson', 'bob.johnson@example.com', '555-123-4567', 'USA'),
  ('Alice', 'Williams', 'alice.williams@example.com', '901-234-5678', 'UK'),
  ('Mike', 'Davis', 'mike.davis@example.com', '111-222-3333', 'Australia'),
  ('Emma', 'Taylor', 'emma.taylor@example.com', '444-555-6666', 'USA'),
  ('David', 'Lee', 'david.lee@example.com', '777-888-9999', 'Canada');



CREATE TABLE Order1 (
  order_id INT AUTO_INCREMENT PRIMARY KEY,
  customer_id INT,
  order_date DATE,
  total_amount DECIMAL(10, 2),
  FOREIGN KEY (customer_id) REFERENCES Custom1(customer_id),
  CHECK (total_amount > 0)
);

INSERT INTO Order1 (customer_id, order_date, total_amount)
VALUES
  (1, '2022-01-01', 100.00),
  (1, '2022-01-15', 200.00),
  (2, '2022-02-01', 50.00),
  (3, '2022-03-01', 150.00),
  (4, '2022-04-01', 250.00),
  (1, '2022-05-01', 300.00),
  (2, '2022-06-01', 400.00),
  (5, '2022-07-01', 500.00),
  (6, '2022-08-01', 600.00),
  (7, '2022-09-01', 700.00);
  
  
SELECT 
  c.country AS Country,
  COUNT(o.order_id) AS OrderCount
FROM Custom1 c
JOIN Order1 o
ON c.customer_id = o.customer_id
GROUP BY c.country
ORDER BY OrderCount DESC
LIMIT 5;