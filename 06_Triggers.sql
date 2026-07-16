-- 06_Triggers.sql
-- SQL Practice: Triggers
-- Note: Syntax shown here is MySQL style. Adjust DELIMITER usage for your DB engine.

-- 1. Audit table to log salary changes
CREATE TABLE Employee_Audit (
    AuditID INT PRIMARY KEY AUTO_INCREMENT,
    EmployeeID INT,
    OldSalary DECIMAL(10,2),
    NewSalary DECIMAL(10,2),
    ChangedAt DATETIME DEFAULT CURRENT_TIMESTAMP
);

DELIMITER //

-- 2. AFTER UPDATE trigger: log every salary change
CREATE TRIGGER trg_SalaryChange
AFTER UPDATE ON Employees
FOR EACH ROW
BEGIN
    IF OLD.Salary <> NEW.Salary THEN
        INSERT INTO Employee_Audit (EmployeeID, OldSalary, NewSalary)
        VALUES (OLD.EmployeeID, OLD.Salary, NEW.Salary);
    END IF;
END //

-- 3. BEFORE INSERT trigger: prevent negative salary
CREATE TRIGGER trg_CheckSalary
BEFORE INSERT ON Employees
FOR EACH ROW
BEGIN
    IF NEW.Salary < 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Salary cannot be negative';
    END IF;
END //

-- 4. AFTER DELETE trigger: log deleted employees
CREATE TABLE Employee_Deleted_Log (
    LogID INT PRIMARY KEY AUTO_INCREMENT,
    EmployeeID INT,
    FirstName VARCHAR(50),
    LastName VARCHAR(50),
    DeletedAt DATETIME DEFAULT CURRENT_TIMESTAMP
);

CREATE TRIGGER trg_EmployeeDelete
AFTER DELETE ON Employees
FOR EACH ROW
BEGIN
    INSERT INTO Employee_Deleted_Log (EmployeeID, FirstName, LastName)
    VALUES (OLD.EmployeeID, OLD.FirstName, OLD.LastName);
END //

DELIMITER ;
