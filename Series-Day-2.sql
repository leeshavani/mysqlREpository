-- Q2. CASE STATEMENTS for Segmentation.
--   a). Using a CASE statement, segment customers into three categories based on their country:(Refer Customers table)
--       "North America" for customers from USA or Canada
--       "Europe" for customers from UK, France, or Germany 
--       "Other" for all remaining countries
-- Select the customerNumber, customerName, and the assigned region as "CustommerSegment".  

create database xyz;
use xyz;

create table customers(
  customerNumber int primary key,
  customerName varchar (50),
  customerCountry varchar(50)
);



insert into customers
(customerNumber, customerName,  customerCountry)
values 
(1, 'John Doe', 'USA'),
(2, 'Jane Smith', 'UK'),
(3, 'Bob Johnson', 'Canada'),
(4, 'Alice Brown', 'France'),
(5, 'Mike Davis', 'Germany'),
(6, 'Emily Chen', 'Australia');


select customerNumber, customerName , 
case 
when customerCountry in ('USA', 'Canada') then 'North America'
when customerCountry in ('UK', 'France', 'Germany') then 'Europe'
else 'other'
end as CustomerSegment 
from customers;

  

