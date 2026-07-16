-- 02_Insert_Data.sql
-- SQL Practice: Inserting Sample Data

INSERT INTO Departments (DepartmentName, Location) VALUES
('IT', 'Chennai'),
('HR', 'Bangalore'),
('Finance', 'Mumbai'),
('Sales', 'Chennai');

INSERT INTO Employees (FirstName, LastName, Email, Salary, HireDate, DepartmentID) VALUES
('Arun', 'Kumar', 'arun.kumar@example.com', 55000.00, '2021-03-15', 1),
('Priya', 'Raj', 'priya.raj@example.com', 62000.00, '2020-07-01', 1),
('Karthik', 'Selvam', 'karthik.selvam@example.com', 48000.00, '2022-01-10', 2),
('Divya', 'Mohan', 'divya.mohan@example.com', 71000.00, '2019-11-20', 3),
('Suresh', 'Babu', 'suresh.babu@example.com', 53000.00, '2023-05-05', 4),
('Meena', 'Ganesh', 'meena.ganesh@example.com', 58000.00, '2021-09-12', 2);

INSERT INTO Projects (ProjectName, StartDate, EndDate, DepartmentID) VALUES
('Website Revamp', '2023-01-01', '2023-06-30', 1),
('Payroll System', '2022-08-01', '2023-02-28', 2),
('Budget Analysis', '2023-03-01', '2023-09-30', 3),
('Market Expansion', '2023-04-01', NULL, 4);
