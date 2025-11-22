-- Q13. TRIGGERS Create the table Emp_BIT.
-- Add below fields in it.
-- ● Name
-- ● Occupation
-- ● Working_date
-- ● Working_hours
-- Insert the data as shown in below query.

CREATE DATABASE ulg;
USE ulg;

CREATE TABLE Emp_BIT (
    Name VARCHAR(50),
    Occupation VARCHAR(50),
    Working_date DATE,
    Working_hours INT
);

INSERT INTO Emp_BIT (Name, Occupation, Working_date, Working_hours)
VALUES
('Raj', 'Engineer', '2024-11-22', 8),
('Meera', 'Analyst', '2024-11-22', 7),
('Karan', 'Developer', '2024-11-22', 9);



DELIMITER $$
CREATE TRIGGER trg_working_hours_check
BEFORE INSERT ON Emp_BIT
FOR EACH ROW
BEGIN
    IF NEW.Working_hours > 12 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'ERROR: Working hours cannot exceed 12 hours';
    END IF;
END$$
DELIMITER ;

