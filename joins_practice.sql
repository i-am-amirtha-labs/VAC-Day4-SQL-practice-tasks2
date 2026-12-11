-- SQL Server: Joins Practice
-- Tables and sample data based on the supplied screenshots.
-- Run this whole script in SQL Server Management Studio (SSMS).

-- Re-run safely: remove old practice tables if they exist.
IF OBJECT_ID('dbo.Students1', 'U') IS NOT NULL DROP TABLE dbo.Students1;
IF OBJECT_ID('dbo.Departments11', 'U') IS NOT NULL DROP TABLE dbo.Departments11;
GO

-- 1. Create Students table
CREATE TABLE dbo.Students1
(
    Student_ID   INT PRIMARY KEY,
    Student_Name VARCHAR(30) NOT NULL,
    Dept_ID      INT NULL,
    Marks        INT NULL,
    City         VARCHAR(30) NULL
);
GO

-- 2. Create Departments table
CREATE TABLE dbo.Departments11
(
    Dept_ID   INT PRIMARY KEY,
    Dept_Name VARCHAR(30) NOT NULL,
    HOD_Name  VARCHAR(30) NOT NULL
);
GO

-- 3. Insert student records
-- The screenshots show the final three rows exactly.
-- The first three rows below use sample Marks/City values because
-- those values are not visible in the supplied screenshots.
INSERT INTO dbo.Students1 (Student_ID, Student_Name, Dept_ID, Marks, City)
VALUES
    (101, 'Arun',   10, 85, 'Chennai'),
    (102, 'Bala',   20, 80, 'Coimbatore'),
    (103, 'Charan', 10, 78, 'Salem'),
    (104, 'Divya',  30, 75, 'Chennai'),
    (105, 'Ezhil', NULL, 55, 'Rajapalayam'),
    (106, 'Gokul',  20, 95, 'Madurai');
GO

-- 4. Insert department records
INSERT INTO dbo.Departments11 (Dept_ID, Dept_Name, HOD_Name)
VALUES
    (10, 'CSE',        'Ramesh'),
    (20, 'ECE',        'Kumar'),
    (30, 'CSBS',       'Suresh'),
    (40, 'Mechanical', 'Raj');
GO

-- 5. Verify the source tables
SELECT * FROM dbo.Students1 ORDER BY Student_ID;
SELECT * FROM dbo.Departments11 ORDER BY Dept_ID;
GO

-- QUESTION 1: INNER JOIN
-- Show only students who have a matching department.
SELECT
    S.Student_Name,
    D.Dept_Name
FROM dbo.Students1 AS S
INNER JOIN dbo.Departments11 AS D
    ON S.Dept_ID = D.Dept_ID
ORDER BY S.Student_ID;
GO

-- QUESTION 2: RIGHT JOIN
-- Show every department, even when no student belongs to it.
-- Student_Name will be NULL for departments with no matching student.
SELECT
    S.Student_Name,
    D.Dept_Name
FROM dbo.Students1 AS S
RIGHT JOIN dbo.Departments11 AS D
    ON S.Dept_ID = D.Dept_ID
ORDER BY D.Dept_ID, S.Student_ID;
GO

-- QUESTION 3: FULL OUTER JOIN
-- Show all students and all departments, including unmatched rows.
SELECT
    S.Student_Name,
    D.Dept_Name
FROM dbo.Students1 AS S
FULL OUTER JOIN dbo.Departments11 AS D
    ON S.Dept_ID = D.Dept_ID
ORDER BY
    CASE WHEN S.Student_ID IS NULL THEN 1 ELSE 0 END,
    S.Student_ID,
    D.Dept_ID;
GO

-- Alternative matching the screenshot's LEFT JOIN + RIGHT JOIN + UNION method:
-- (UNION removes duplicate rows.)
SELECT S.Student_Name, D.Dept_Name
FROM dbo.Students1 AS S
LEFT JOIN dbo.Departments11 AS D
    ON S.Dept_ID = D.Dept_ID
UNION
SELECT S.Student_Name, D.Dept_Name
FROM dbo.Students1 AS S
RIGHT JOIN dbo.Departments11 AS D
    ON S.Dept_ID = D.Dept_ID;
GO
