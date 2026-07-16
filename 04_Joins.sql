-- 04_Joins.sql
-- SQL Practice: JOIN Queries

-- 1. INNER JOIN: Employees with their Department names
SELECT e.FirstName, e.LastName, d.DepartmentName
FROM Employees e
INNER JOIN Departments d ON e.DepartmentID = d.DepartmentID;

-- 2. LEFT JOIN: All departments, even if no employees
SELECT d.DepartmentName, e.FirstName, e.LastName
FROM Departments d
LEFT JOIN Employees e ON d.DepartmentID = e.DepartmentID;

-- 3. RIGHT JOIN: All employees, even if department is missing
SELECT e.FirstName, e.LastName, d.DepartmentName
FROM Departments d
RIGHT JOIN Employees e ON d.DepartmentID = e.DepartmentID;

-- 4. JOIN with Projects: Which department handles which project
SELECT p.ProjectName, d.DepartmentName
FROM Projects p
INNER JOIN Departments d ON p.DepartmentID = d.DepartmentID;

-- 5. Multiple JOINs: Employees, Department, and Projects together
SELECT e.FirstName, e.LastName, d.DepartmentName, p.ProjectName
FROM Employees e
INNER JOIN Departments d ON e.DepartmentID = d.DepartmentID
INNER JOIN Projects p ON d.DepartmentID = p.DepartmentID
ORDER BY d.DepartmentName;

-- 6. SELF JOIN example (employees in same department)
SELECT e1.FirstName AS Employee1, e2.FirstName AS Employee2, e1.DepartmentID
FROM Employees e1
INNER JOIN Employees e2
    ON e1.DepartmentID = e2.DepartmentID
   AND e1.EmployeeID <> e2.EmployeeID;
