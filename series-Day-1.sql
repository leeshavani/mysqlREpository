-- Q1.SELECT clause with WHERE, AND, DISTINCT, Wild Card (LIKE)
--  a). Fetch the employee number, first name and last name of those employees who are working as Sales Rep reporting to employee with employee number 1102 (Refer employee table) .

create database cmpy;
use cmpy;

create table emp(
  employee_name int primary key,
  first_name varchar(50),
  last_name varchar(50),
  job_title varchar(20)
);  

insert into emp
(employee_name, first_name, last_name, job_title)
values 
(1101, 'John', 'Doe', 'Software Engineer'),
(1102, 'Jane', 'Smith', 'Sales Representative'),
(1103, 'Bob', 'Johnson', 'Marketing Manager'),
(1104, 'Alice', 'Williams', 'Data Analyst'),
(1105, 'Mike', 'Davis', 'Sales Representative');
  
select employee_name, employee_name, last_name from emp
where job_title = 'Sales Representative' 
and employee_name = 1102;


-- b). Show the unique productline values containing the word cars at the end from the products table.

create table products(
productNumber int primary key,
productLine varchar(50),
productName varchar(50),
productDescription varchar(30)
);

insert into products
(productNumber, productLine, productName, productDescription)
values 
(1001, 'Classic Cars', '1969 Harley Davidson', 'Motorcycle'),
(1002, 'Vintage Cars', '1957 Chevy Pickup', 'Truck'),
(1003, 'Motorcycles', '1982 Ducati 900', 'Motorcycle'),
(1004, 'Classic Cars', '1962 LanciaA Delta', 'car'),
(1005, 'Vintage Cars', '1948 Porsche 356', 'car');


select distinct productLine
from products
where productLine like '%car';
