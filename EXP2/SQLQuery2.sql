CREATE DATABASE NEW;
USE NEW

CREATE TABLE Employee (
    EmpID INT PRIMARY KEY,
    Ename VARCHAR(50),
    Department VARCHAR(50),
    ManagerID INT
);

INSERT INTO Employee (EmpID, Ename, Department, ManagerID) VALUES
(11, 'Priya',     'Marketing',    NULL),
(12, 'Arjun',     'Sales',        11),
(13, 'Lavanya',   'IT',           11),
(14, 'Rohit',     'Sales',        12),
(15, 'Samaira',   'IT',           13),
(16, 'Karan',     'Marketing',    11);

SELECT
    E1.Ename AS EmployeeName,
    E1.Department AS EmployeeDept,
    E2.Ename AS ManagerName,
    E2.Department AS ManagerDept
FROM
    Employee E1
LEFT OUTER JOIN
    Employee E2
ON
    E1.ManagerID = E2.EmpID;
