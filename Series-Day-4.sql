-- Q4. CONSTRAINTS: Primary, key, foreign key, Unique, check, not null, default
-- Create a new database named and Customers_Orders and add the following tables as per the descriptiona. 
-- Create a table named Customers to store customer information. Include the following columns:
-- customer_id: This should be an integer set as the PRIMARY KEY and AUTO_INCREMENT.
-- first_name: This should be a VARCHAR(50) to store the customer's first name.
-- last_name: This should be a VARCHAR(50) to store the customer's last name.
-- email: This should be a VARCHAR(255) set as UNIQUE to ensure no duplicate email addresses exist.
-- phone_number: This can be a VARCHAR(20) to allow for different phone number formats.
-- Add a NOT NULL constraint to the first_name and last_name columns to ensure they always have a value.

CREATE DATABASE Customers_Orders;

USE Customers_Orders;

CREATE TABLE Customers (
  customer_id INT AUTO_INCREMENT PRIMARY KEY,
  first_name VARCHAR(50) NOT NULL,
  last_name VARCHAR(50) NOT NULL,
  email VARCHAR(255) UNIQUE,
  phone_number VARCHAR(20)
);

INSERT INTO Customers (first_name, last_name, email, phone_number)
VALUES
  ('John', 'Doe', 'john.doe@example.com', '123-456-7890'),
  ('Jane', 'Smith', 'jane.smith@example.com', '987-654-3210'),
  ('Bob', 'Johnson', 'bob.johnson@example.com', '555-123-4567'),
  ('Alice', 'Williams', 'alice.williams@example.com', '901-234-5678'),
  ('Mike', 'Davis', 'mike.davis@example.com', '111-222-3333');

--  b). Create a table named Orders to store information about customer orders. Include the following columns:
--  order_id: This should be an integer set as the PRIMARY KEY and AUTO_INCREMENT.
--  customer_id: This should be an integer referencing the customer_id in the Customers table (FOREIGN KEY).
--  order_date: This should be a DATE data type to store the order date. 
--  total_amount: This should be a DECIMAL(10,2) to store the total order amount.
--  Constraints:
--  a) Set a FOREIGN KEY constraint on customer_id to reference the Customers table.Page.
--  b) Add a CHECK constraint to ensure the total_amount is always a positive value. 


CREATE TABLE Orders (
  order_id INT AUTO_INCREMENT PRIMARY KEY,
  customer_id INT,
  order_date DATE,
  total_amount DECIMAL(10, 2),
  FOREIGN KEY (customer_id) REFERENCES Customers(customer_id),
  CHECK (total_amount > 0)
);

INSERT INTO Orders (customer_id, order_date, total_amount)
VALUES
  (1, '2022-01-01', 100.00),
  (1, '2022-01-15', 200.00),
  (2, '2022-02-01', 50.00),
  (3, '2022-03-01', 150.00),
  (4, '2022-04-01', 250.00),
  (1, '2022-05-01', 300.00),
  (2, '2022-06-01', 400.00),
  (5, '2022-07-01', 500.00);



  
  
  
  
  
  
  
  