-- Q12. ERROR HANDLING in SQL Create the table Emp_EH.
-- Below are its fields.
-- ● EmpID (Primary Key)
-- ● EmpName
-- ● EmailAddress
-- Create a procedure to accept the values for the columns in Emp_EH. Handle the
-- error using exception handling concept. Show the message as “Error occurred” in
-- case of anything wrong.

CREATE DATABASE handling;
USE handling;

CREATE TABLE Emp_EH (
    EmpID INT PRIMARY KEY,
    EmpName VARCHAR(100),
    EmailAddress VARCHAR(150)
);

INSERT INTO Emp_EH (EmpID, EmpName, EmailAddress)
VALUES
(1, 'John Doe', 'john@example.com'),
(2, 'Amit Sharma', 'amit@example.com');


DELIMITER $$

CREATE PROCEDURE Insert_Employee_EH (
    IN p_EmpID INT,
    IN p_EmpName VARCHAR(100),
    IN p_Email VARCHAR(150)
)
BEGIN
    DECLARE CONTINUE HANDLER FOR SQLEXCEPTION
    BEGIN
        SELECT 'Error occurred' AS Message;
    END;
    INSERT INTO Emp_EH (EmpID, EmpName, EmailAddress)
    VALUES (p_EmpID, p_EmpName, p_Email);
    SELECT 'Record Inserted Successfully' AS Message;
END $$
DELIMITER ;





