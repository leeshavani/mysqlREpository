-- Q11.Subqueries and their applications
-- a). Find out how many product lines are there for which the buy price value is
-- greater than the average of buy price value. Show the output as product line and
-- its count.

CREATE DATABASE subqueries;
USE subqueries;

CREATE TABLE Products (
    productCode VARCHAR(20) PRIMARY KEY,
    productName VARCHAR(50),
    productLine VARCHAR(50),
    buyPrice DECIMAL(10,2)
);

INSERT INTO Products (productCode, productName, productLine, buyPrice) VALUES
('S10_1678', '1969 Harley Davidson Ultimate Chopper', 'Motorcycles', 48.81),
('S10_1949', '1952 Alpine Renault 1300', 'Classic Cars', 98.58),
('S12_4675', '1969 Ford Falcon', 'Vintage Cars', 62.00),
('S18_2795', '1928 Ford Phaeton Deluxe', 'Vintage Cars', 51.10),
('S18_3278', '1939 Chevrolet Deluxe Coupe', 'Classic Cars', 85.90),
('S24_1578', '1966 Shelby Cobra', 'Motorcycles', 120.00),
('S24_2000', '1998 Ferrari F430', 'Sports Cars', 150.00),
('S32_2509', '1969 Dodge Charger', 'Sports Cars', 90.00);

SELECT 
    productLine,
    COUNT(*) AS product_count
FROM 
    Products
WHERE 
    buyPrice > (SELECT AVG(buyPrice) FROM Products)
GROUP BY 
    productLine;


