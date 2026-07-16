-- 03_Select_Queries.sql
-- SQL Practice: SELECT Queries

-- 1. Basic select
SELECT * FROM Employees;

-- 2. Select specific columns
SELECT FirstName, LastName, Salary FROM Employees;

-- 3. WHERE clause
SELECT * FROM Employees WHERE Salary > 55000;

-- 4. ORDER BY
SELECT FirstName, LastName, Salary
FROM Employees
ORDER BY Salary DESC;

-- 5. LIKE operator
SELECT * FROM Employees WHERE FirstName LIKE 'A%';

-- 6. GROUP BY with aggregate function
SELECT DepartmentID, COUNT(*) AS TotalEmployees, AVG(Salary) AS AvgSalary
FROM Employees
GROUP BY DepartmentID;

-- 7. HAVING clause
SELECT DepartmentID, AVG(Salary) AS AvgSalary
FROM Employees
GROUP BY DepartmentID
HAVING AVG(Salary) > 50000;

-- 8. BETWEEN operator
SELECT * FROM Employees
WHERE HireDate BETWEEN '2021-01-01' AND '2022-12-31';

-- 9. IN operator
SELECT * FROM Departments
WHERE Location IN ('Chennai', 'Mumbai');

-- 10. DISTINCT
SELECT DISTINCT Location FROM Departments;
