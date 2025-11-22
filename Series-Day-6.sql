-- Q6. SELF JOIN
-- a. Create a table project with below fields.
-- ● EmployeeID : integer set as the PRIMARY KEY and AUTO_INCREMENT.
-- ● FullName: varchar(50) with no null values
-- ● Gender : Values should be only ‘Male’ or ‘Female’
-- ● ManagerID: integer Add below data into it.
-- Find out the names of employees and their related managers.


CREATE DATABASE PRO;
USE PRO;

CREATE TABLE project (
EmployeeID INT AUTO_INCREMENT PRIMARY KEY,
FullName VARCHAR(50) NOT NULL,
Gender ENUM('Male', 'Female'),
ManagerID INT
);

INSERT INTO project (FullName, Gender, ManagerID)
VALUES
('John Doe', 'Male', NULL),
('Jane Smith', 'Female', 1),
('Alice Johnson', 'Female', 1),
('Robert Brown', 'Male', 2),
('Emily Clark', 'Female', 2);

SELECT
e.FullName AS EmployeeName,
m.FullName AS ManagerName
FROM
project e
LEFT JOIN
project m
ON
e.ManagerID = m.EmployeeID;




 
  
