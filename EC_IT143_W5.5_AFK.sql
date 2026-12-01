/*****************************************************************************************************************
NAME:    EC-IT143-W5.5-AFK
PURPOSE: The Purpose of this script is to Write an SQL select statement to find the top three employees who have the highest salary in each department....

MODIFICATION LOG:
Ver      Date        Author        Description
-----   ----------   -----------   -------------------------------------------------------------------------------
1.0     12/01/2022  AFKARGBO       1. Built this script for EC IT143


RUNTIME: 
Xs

NOTES: 
This script is design to give solution to find the top three employees who have the highest salary in each department....
 
******************************************************************************************************************/

-- Q1: Write an SQL select statement to find the top three employees who have the highest salary in each department.?

-- A1: Below is a Solution to the above question...

SELECT GETDATE() AS my_date;




CREATE DATABASE EmployeeDB;

USE EmployeeDB;

CREATE TABLE employee_salary (
    employee_id INT PRIMARY KEY,
    employee_name VARCHAR(100),
    department_id INT,
    employee_salary INT
);

INSERT INTO employee_salary
(employee_id, employee_name, department_id, employee_salary)
VALUES
(1, 'Rowan Shepherd', 1, 1000),
(2, 'Rimsha Melendez', 1, 900),
(3, 'Tiah Sanford', 1, 900),
(4, 'Cayden Mcclure', 1, 700),
(5, 'Ellena Dyer', 2, 1200),
(6, 'Marcus Knox', 2, 800),
(7, 'Tashan Dalby', 2, 700),
(8, 'Arif Sutherland', 2, 500);

SELECT *
FROM employee_salary;

SELECT
    employee_id,
    employee_name,
    department_id,
    employee_salary
FROM
(
    SELECT
        employee_id,
        employee_name,
        department_id,
        employee_salary,

        DENSE_RANK() OVER (
            PARTITION BY department_id
            ORDER BY employee_salary DESC
        ) AS salary_rank

    FROM employee_salary
) AS ranked_employees

WHERE salary_rank <= 3

ORDER BY
    department_id,
    employee_salary DESC;

    SELECT
    employee_id,
    employee_name,
    department_id,
    employee_salary,
    DENSE_RANK() OVER (
        PARTITION BY department_id
        ORDER BY employee_salary DESC
    ) AS salary_rank
FROM employee_Salary;


