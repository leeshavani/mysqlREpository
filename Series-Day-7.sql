-- Q7. DDL Commands: Create, Alter, Rename
-- a. Create table facility. Add the below fields into it.
-- ● Facility_ID
-- ● Name
-- ● State
-- ● Country
-- i) Alter the table by adding the primary key and auto increment to Facility_ID column.
-- ii) Add a new column city after name with data type as varchar which should not
-- accept any null values.

CREATE DATABASE ddl;
USE ddl;

CREATE TABLE facility (
 facility_ID INT,
 Name VARCHAR(100),
 State VARCHAR(100),
 Country VARCHAR(100)
);

ALTER TABLE facility
MODIFY facility_ID INT PRIMARY KEY AUTO_INCREMENT;

ALTER TABLE facility
ADD COLUMN city VARCHAR(100) NOT NULL AFTER Name;

select * from facility;