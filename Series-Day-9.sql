-- Q9. Stored Procedures in SQL with parameters
-- a. Create a stored procedure Get_country_payments which takes in year and
-- country as inputs and gives year wise, country wise total amount as an output.
-- Format the total amount to nearest thousand unit (K)
-- Tables: Customers, Payments

CREATE DATABASE proceed;
USE proceed;

CREATE TABLE Customers (
    customerNumber INT PRIMARY KEY,
    customerName VARCHAR(100),
    country VARCHAR(50)
);
INSERT INTO Customers (customerNumber, customerName, country) VALUES
(101, 'Alpha Traders', 'USA'),
(102, 'Global Mart', 'India'),
(103, 'Metro Supplies', 'USA'),
(104, 'Pacific Goods', 'Canada');


CREATE TABLE Payments (
    payment_id INT PRIMARY KEY AUTO_INCREMENT,
    customerNumber INT,
    paymentDate DATE,
    amount DECIMAL(10, 2),
    FOREIGN KEY (customerNumber) REFERENCES Customers(customerNumber)
);
INSERT INTO Payments (payment_id, customerNumber, paymentDate, amount) VALUES
(1, 101, '2023-02-15', 4500),
(2, 102, '2023-05-10', 7800),
(3, 103, '2024-01-20', 12000),
(4, 102, '2024-07-11', 15000),
(5, 101, '2024-04-19', 21000),
(6, 104, '2023-06-25', 5000);

DELIMITER $$

CREATE PROCEDURE Get_country_payments (
    IN input_year INT,
    IN input_country VARCHAR(50)
)
BEGIN
    SELECT 
        input_year AS Year,
        input_country AS Country,
        CONCAT(ROUND(SUM(p.amount) / 1000, 1), 'K') AS TotalAmount_K
    FROM Payments p
    JOIN Customers c ON p.customerNumber = c.customerNumber
    WHERE YEAR(p.paymentDate) = input_year
      AND c.country = input_country;
END $$




