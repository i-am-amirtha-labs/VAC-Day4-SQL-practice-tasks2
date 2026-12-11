# SQL Joins – Practice Questions

This repository contains SQL Server practice for `INNER JOIN`, `RIGHT JOIN`, and `FULL OUTER JOIN`, plus screenshots of the SSMS work.

## Files

- `joins_practice.sql` – complete runnable SQL Server script.
- `screenshots/` – screenshots supplied for the practice.

## How to run

1. Open SQL Server Management Studio (SSMS).
2. Connect to your SQL Server instance.
3. Click **New Query**.
4. Open `joins_practice.sql`, copy its contents into the query window, or use **File → Open → File**.
5. Execute the script.
6. Check the **Results** tab after each SELECT statement.

> Note: The screenshots show the final three student rows and all four department rows. The first three students' Marks and City values are not readable in the screenshots, so sample values are used for those two columns. Their names and department matches follow the screenshot results.

## What each join does

- **INNER JOIN:** returns only rows where a student and department have matching `Dept_ID` values.
- **RIGHT JOIN:** returns every department; a department without students has `NULL` for `Student_Name`.
- **FULL OUTER JOIN:** returns all students and all departments; unmatched values on the other side appear as `NULL`.

## Expected join result shape

- INNER JOIN: 5 matched students.
- RIGHT JOIN: 5 matched students plus the Mechanical department with `Student_Name = NULL`.
- FULL OUTER JOIN: all matched students, Ezhil with `Dept_Name = NULL`, and Mechanical with `Student_Name = NULL`.

## Screenshots

See the `screenshots` folder for the original reference screenshots.
