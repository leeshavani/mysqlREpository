-- Q3. Group By with Aggregation functions and Having clause, Date and Time functions.
--    a). Using the OrderDetails table, identify the top 10 products (by productCode) with the highest total order quantity across all orders.

create database product;
use product;

create table OrderDetails(
  productCode int primary key,
  productName varchar (50),
  productOrdered int not null
);

 
insert into OrderDetails
(productCode, productName, productOrdered)
values 
('1001', 'AC', 10),
('1002', 'Refrigerator', 20),
('1003', 'Macbook', 15),
('1004', 'Cooler', 5),
('1005', 'dryer', 25);

select 
productCode, 
sum(productOrdered) as totalOrders
from OrderDetails
group by productCode
order by totalOrders desc 
limit 10;


-- b).Company wants to analyse payment frequency by month. Extract the month name from the payment date to count the total number of payments for each month and include only those months with a payment count exceeding 20. Sort the results by total number of payments in descending order. (Refer Payments table).

create table payments(
   paymentDate date 
);
drop table payments;

insert into payments 
(paymentDate)
values
('2022-01-01'),
  ('2022-01-05'),
  ('2022-01-10'),
  ('2022-02-01'),
  ('2022-02-05'),
  ('2022-03-01'),
  ('2022-03-05'),
  ('2022-03-10'),
  ('2022-03-15'),
  ('2022-03-20'),
  ('2022-03-25'),
  ('2022-04-01'),
  ('2022-04-05'),
  ('2022-04-10'),
  ('2022-04-15'),
  ('2022-04-20'),
  ('2022-04-25'),
  ('2022-04-30'),
  ('2022-05-01'),
  ('2022-05-05'),
  ('2022-05-10'),
  ('2022-05-15'),
  ('2022-05-20'),
  ('2022-05-25'),
  ('2022-04-01'),
  ('2022-04-05'),
  ('2022-04-10'),
  ('2022-04-15');
  
select 
monthname(paymentDate) as MonthName,
count(*) as TotalPayments
from payments 
group by MonthName
having TotalPayments>20
order by TotalPayments desc;