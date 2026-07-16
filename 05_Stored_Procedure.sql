-- 05_Stored_Procedure.sql
-- SQL Practice: Stored Procedures
-- Note: Syntax shown here is MySQL style. Adjust DELIMITER usage for your DB engine.

DELIMITER //

-- 1. Simple procedure: Get all employees of a department
CREATE PROCEDURE GetEmployeesByDepartment(IN deptId INT)
BEGIN
    SELECT * FROM Employees WHERE DepartmentID = deptId;
END //

-- 2. Procedure with OUT parameter: Get average salary of a department
CREATE PROCEDURE GetAverageSalary(IN deptId INT, OUT avgSalary DECIMAL(10,2))
BEGIN
    SELECT AVG(Salary) INTO avgSalary
    FROM Employees
    WHERE DepartmentID = deptId;
END //

-- 3. Procedure to insert a new employee
CREATE PROCEDURE AddEmployee(
    IN fName VARCHAR(50),
    IN lName VARCHAR(50),
    IN emailId VARCHAR(100),
    IN sal DECIMAL(10,2),
    IN hDate DATE,
    IN deptId INT
)
BEGIN
    INSERT INTO Employees (FirstName, LastName, Email, Salary, HireDate, DepartmentID)
    VALUES (fName, lName, emailId, sal, hDate, deptId);
END //

-- 4. Procedure to give a salary raise (percentage based)
CREATE PROCEDURE GiveSalaryRaise(IN deptId INT, IN percentage DECIMAL(5,2))
BEGIN
    UPDATE Employees
    SET Salary = Salary + (Salary * percentage / 100)
    WHERE DepartmentID = deptId;
END //

DELIMITER ;

-- Example calls:
-- CALL GetEmployeesByDepartment(1);
-- CALL AddEmployee('Ravi', 'Shankar', 'ravi.shankar@example.com', 50000, '2023-08-01', 1);
-- CALL GiveSalaryRaise(1, 10);
