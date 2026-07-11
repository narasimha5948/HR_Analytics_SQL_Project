SHOW DATABASES;
USE HR_Analytics;
CREATE TABLE Departments (
Department_ID INT PRIMARY KEY,
DEpartment_Name VARCHAR(100)
);
CREATE TABLE Employees (
Employee_ID INT PRIMARY KEY,
Employee_Name VARCHAR(100),
Gender CHAR(1),
Age TINYINT,
Salary DECIMAL(10,2),
Joining_Date DATE,
Department_ID INT,
Manager_ID INT,
FOREIGN KEY (Department_ID) REFERENCES Departments (Department_ID)
);
CREATE TABLE Projects (
Project_ID INT PRIMARY KEY,
Project_Name VARCHAR(100),
Project_Budget DECIMAL(12,2)
);
CREATE Table Employee_Projects (
Employee_ID INT,
Project_ID INT, PRIMARY KEY (Employee_ID, Project_ID),
FOREIGN KEY (Employee_ID) REFERENCES Employees(Employee_ID),
FOREIGN KEY (Project_ID) REFERENCES Projects(Project_ID)
);
CREATE Table Salaries (
Salary_Id INT PRIMARY KEY,
Employee_ID INT,
Basic_Salary DECIMAL(10,2),
Bonus DECIMAL(10,2),
FOREIGN KEY (Employee_ID) REFERENCES Employees(Employee_ID)
);
 INSERT INTO Departments (Department_ID , Department_Name)
 VALUES 
 (1, 'Human Resources'),
 (2, 'Finace'),
 (3, 'IT'),
 (4, 'Sales'),
 (5, 'Marketing'),
 (6, 'operations'),
 (7, 'Customer Supoort'),
 (8, 'Research & Development'),
 (9, 'Administration'),
 (10, 'Legal');
 use HR_Analytics;
 SELECT DATABASE();
 SELECT * FROM Departments;
 INSERT INTO Employees ( Employee_ID, Employee_Name , Gender, Age, Salary , Joining_Date , Department_ID, Manager_ID)
 VALUES 
 (101, 'Rahul Sharma', 'M', 28, 45000, '2023-01-15', 3, NULL),
 (102, 'Priya Reddy', 'F', 30, 55000, '2022-03-20', 2, 101),
 (103, 'Arjun Kumar', 'M', 26, 48000, '2023-06-10', 3, 101),
 (104, 'Sneha Patel', 'F', 32, 65000, '2021-08-05', 1, 102),
(105, 'Vikram Singh', 'M', 35, 70000, '2020-02-18', 4, 102),
(106, 'Anjali Rao', 'F', 27, 52000, '2023-04-12', 5, 105),
(107, 'Kiran Kumar', 'M', 29, 58000, '2022-11-01', 6, 105),
(108, 'Meera Nair', 'F', 31, 62000, '2021-09-25', 7, 104),
(109, 'Rohit Verma', 'M', 33, 75000, '2019-12-10', 8, 105),
(110, 'Pooja Sharma', 'F', 25, 47000, '2024-01-08', 9, 104);
 USE HR_Analytics;
SELECT * FROM Employees;
INSERT INTO Projects (Project_ID, Project_Name, Project_Budget)
VALUES 
(201, 'HR Management System', 500000),
(202, 'Sales Dashboard', 350000),
(203, 'Customer Analytics', 450000),
(204, 'Inventory Management', 600000),
(205, 'Payroll Automation', 400000),
(206, 'Mobile Banking App', 1200000),
(207, 'E-Commerce Website', 900000),
(208, 'AI Chatbot', 800000),
(209, 'Data Warehouse', 1500000),
(210, 'Cloud Migration', 2000000);
USE HR_Analytics;
SELECT DATABASE();
SELECT * FROM Projects;
INSERT INTO Employee_Projects (Employee_ID, Project_ID)
VALUES 
(101, 201),
(101, 209),
(102, 202),
(102, 205),
(103, 203),
(104, 201),
(104, 208),
(105, 204),
(105, 210),
(106, 205),
(107, 206),
(108, 207),
(109, 209),
(109, 210),
(110, 202);
USE HR_Analytics;
select Database();
SELECT * FROM Employee_Projects;
INSERT INTO Salaries (Salary_ID, Employee_ID, Basic_Salary, Bonus)
VALUES 
(301, 101, 45000, 5000),
(302, 102, 55000, 6000),
(303, 103, 48000, 4000),
(304, 104, 65000, 8000),
(305, 105, 70000, 10000),
(306, 106, 52000, 5000),
(307, 107, 58000, 6000),
(308, 108, 62000, 7000),
(309, 109, 75000, 12000),
(310, 110, 47000, 3000);
SELECT * FROM Salaries;
SELECT * FROM Employees;
SELECT Employee_Name , Salary 
FROM Employees;
SELECT Employee_Name, Salary 
FROM Employees 
WHERE Salary > 60000;
SELECT Employee_Name , Department_Name 
FROM Employees 
INNER JOIN Departments 
ON Employees . Department_ID = Departments . Department_ID
WHERE Department_Name = 'IT';
SELECT Employee_Name , Salary 
FROM Employees 
ORDER BY Salary DESC;
SELECT COUNT(*)
FROM Employees;
SELECT SUM(Salary)
FROM Employees;
SELECT AVG(Salary)
FROM Employees;
SELECT MAX(Salary)
FROM Employees;
SELECT MIN(Salary)
FROM Employees;
SELECT d. Department_Name, COUNT(*) AS Total_Employees 
FROM Employees e
INNER JOIN Departments d
ON e. Department_ID = d. Department_ID 
GROUP BY d. Department_Name;
SELECT d. Department_Name , AVG(e.Salary) AS Average_Salary
FROM Employees e
INNER JOIN Departments d
ON e. Employee_ID = d. Department_ID
GROUP BY d. Department_Name;
SELECT d. Department_Name, COUNT(*) AS Total_Employees 
FROM Employees e 
INNER JOIN Departments d
ON e. Employee_ID = d. Department_ID 
GROUP BY d. Department_Name 
HAVING COUNT(*) > 1;
SELECT * FROM Employees;
SELECT * FROM Departments;
SELECT Employee_ID, Employee_Name, Department_ID
FROM Employees;
SELECT e.Employee_Name,
       d.Department_Name
FROM Employees e
INNER JOIN Departments d
ON e.Department_ID = d.Department_ID;
SELECT d. Department_Name, AVG(e.Salary) AS Average_Salary
FROM Employees e
INNER JOIN Departments d
ON e.Department_ID = d. Department_ID 
GROUP BY d. Department_Name 
ORDER BY Average_Salary DESC
LIMIT 1;
USE HR_Analytics;
SELECT Employee_Name , Salary 
FROM Employees 
WHERE Salary >
(  
    SELECT AVG(Salary)
	FROM Employees 
    );
SELECT Employee_Name , Salary 
FROM Employees 
ORDER BY Salary DESC
LIMIT 3;
SELECT d. Department_Name, SUM(e.Salary) AS Total_Salary
FROM Employees e
INNER JOIN Departments d
ON e. Department_ID = d. Department_ID 
GROUP BY d.Department_Name;
SELECT d.Department_Name,
       SUM(e.Salary) AS Total_Salary
FROM Employees e
INNER JOIN Departments d
ON e.Department_ID = d.Department_ID
GROUP BY d.Department_Name
ORDER BY Total_Salary DESC
LIMIT 1;
SELECT e.Employee_Name , p. Project_Name 
FROM Employees e
INNER JOIN Employee_Projects ep
ON e.Employee_ID = ep.Employee_ID
INNER JOIN Projects p
ON ep.Project_ID = p.Project_ID;
USE HR_Analytics;
SELECT * FROM Employee_Projects;
SHOW TABLES;
SELECT * FROM Projects;
INSERT INTO Projects
(Project_ID, Project_Name, Project_Budget)
VALUES
(201, 'HR Management System', 500000),
(202, 'Sales Dashboard', 350000),
(203, 'Customer Analytics', 450000),
(204, 'Inventory Management', 600000),
(205, 'Payroll Automation', 400000),
(206, 'Mobile Banking App', 1200000),
(207, 'E-Commerce Website', 900000),
(208, 'AI Chatbot', 800000),
(209, 'Data Warehouse', 1500000),
(210, 'Cloud Migration', 2000000);
SELECT e. Employee_Name, COUNT(ep.Project_ID) AS Total_Projects
FROM Employees e
INNER JOIN Employee_Projects ep
ON e. Employee_ID = ep . Employee_ID
GROUP BY e.Employee_Name
HAVING COUNT(ep.Project_ID) >1;
SELECT Project_Name, Project_Budget
FROM Projects 
ORDER BY Project_Budget DESC
LIMIT 1;
SELECT p. Project_Name, COUNT(ep.Employee_ID) AS Total_Employees
FROM Projects p
INNER JOIN Employee_Projects ep
ON p. Project_ID = ep. Project_ID
GROUP BY p.Project_Name;
SELECT p. Project_Name, COUNT(ep. Employee_ID) AS Total_Employees
FROM Projects p
INNER JOIN Employee_Projects ep
ON p.Project_ID = ep.Project_ID
GROUP BY p. Project_Name
HAVING COUNT(ep.Employee_ID) >1;
SELECT Employee_Name, Salary,
ROW_NUMBER() OVER (ORDER BY Salary DESC) AS Row_Num
FROM Employees;
USE HR_Analytics;
SELECT Employee_Name , Salary, 
RANK() OVER (ORDER BY Salary DESC) AS Rank_Num
FROM Employees;
SELECT Employee_Name , Salary, 
DENSE_RANK() OVER (ORDER BY Salary DESC) AS Dense_Ran
FROM Employees;
SELECT Employee_Name, Department_ID, Salary,
ROW_NUMBER() OVER 
(
   PARTITION BY Department_ID
   ORDER BY Salary DESC
) AS ROW_Num
FROM Employees;
SELECT Employee_Name , Department_ID, Salary, 
RANK() OVER 
( 
    PARTITION BY Department_ID 
    ORDER BY Salary DESC
) AS Rank_Num
FROM Employees;
With Average_Salary AS
(
    SELECT AVG(Salary) AS AVG_Salary 
    FROM Employees 
)
SELECT Employee_Name, Salary 
FROM Employees, Average_Salary 
WHERE Salary > Avg_Salary;
SELECT AVG(Salary)
FROM Employees;
CREATE VIEW Employee_Details AS
SELECT e.Employee_Name,
       d.Department_Name,
       e.Salary
FROM Employees e
INNER JOIN Departments d
ON e.Department_ID = d.Department_ID;
SELECT * FROM Employee_Details;
WITH RankedEmployees AS
(
    SELECT Employee_Name,
           Department_ID,
           Salary,
           ROW_NUMBER() OVER
           (
               PARTITION BY Department_ID
               ORDER BY Salary DESC
           ) AS Row_Num
    FROM Employees
)
SELECT *
FROM RankedEmployees
WHERE Row_Num = 1;
CREATE VIEW Department_Salary AS
SELECT d.Department_Name,
       SUM(e.Salary) AS Total_Salary
FROM Employees e
INNER JOIN Departments d
ON e.Department_ID = d.Department_ID
GROUP BY d.Department_Name;
WITH Project_Count AS
(
    SELECT Employee_ID,
           COUNT(Project_ID) AS Total_Projects
    FROM Employee_Projects
    GROUP BY Employee_ID
)
SELECT e.Employee_Name,
       pc.Total_Projects
FROM Employees e
INNER JOIN Project_Count pc
ON e.Employee_ID = pc.Employee_ID
WHERE pc.Total_Projects > 1;
