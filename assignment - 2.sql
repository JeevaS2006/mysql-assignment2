use employee;
show tables;
SELECT * FROM Employees;
SELECT * FROM Departments;
SELECT * FROM Locations;
SELECT DISTINCT salary
FROM Employees;
SELECT age AS Employee_Age,salary AS Employee_Salary FROM Employees;
SELECT
    age AS Employee_Age,
    salary AS Employee_Salary
FROM Employees;
SELECT *
FROM Employees
WHERE salary > 50000
AND hire_date < '2016-01-01';
SELECT *
FROM Employees
WHERE designation IS NULL;
UPDATE Employees
SET designation = 'Data Scientist'
WHERE employee_id = 11;
SELECT * FROM Employees;
SELECT *
FROM Employees
ORDER BY department_id ASC, salary DESC;
SELECT *
FROM Employees
WHERE YEAR(hire_date) = 2018
LIMIT 5;
SELECT SUM(e.salary) AS Total_Salary
FROM Employees e
JOIN Departments d
ON e.department_id = d.department_id
WHERE d.department_name = 'Finance';
SELECT SUM(e.salary) AS Total_Salary
FROM Employees e
JOIN Departments d
ON e.department_id = d.department_id
WHERE d.department_name = 'Finance';
SELECT MIN(age) AS Minimum_Age
FROM Employees;

SELECT l.location_name,
       MAX(e.salary) AS Maximum_Salary
FROM Employees e
JOIN Locations l
ON e.location_id = l.location_id
GROUP BY l.location_name;
SELECT designation,
       AVG(salary) AS Average_Salary
FROM Employees
WHERE designation LIKE '%Analyst%'
GROUP BY designation;
SELECT d.department_name,
       COUNT(e.employee_id) AS Total_Employees
FROM Departments d LEFT JOIN Employees e ON d.department_id = e.department_id GROUP BY d.department_id, d.department_name HAVING COUNT(e.employee_id) < 3;
SELECT l.location_name,
       AVG(e.age) AS Average_Age
FROM Employees e
JOIN Locations l
ON e.location_id = l.location_id WHERE e.gender = 'F' GROUP BY l.location_id, l.location_name HAVING AVG(e.age) < 30;
SELECT e.employee_name,
       e.designation,
       d.department_name
FROM Employees e
INNER JOIN Departments d
ON e.department_id = d.department_id;
SELECT d.department_name,
       COUNT(e.employee_id) AS Total_Employees
FROM Departments d
LEFT JOIN Employees e
ON d.department_id = e.department_id
GROUP BY d.department_id, d.department_name;
SELECT l.location_name,
       e.employee_name
FROM Employees e
RIGHT JOIN Locations l
ON e.location_id = l.location_id;
SELECT d.department_name,
       l.location_name
FROM Departments d
CROSS JOIN Locations l;
SELECT e1.employee_name AS Employee_1,
       e2.employee_name AS Employee_2,
       e1.department_id
FROM Employees e1
JOIN Employees e2
ON e1.department_id = e2.department_id
AND e1.employee_id < e2.employee_id;
SELECT employee_name,
       salary,
       RANK() OVER (ORDER BY salary DESC) AS Salary_Rank
FROM Employees;
SELECT employee_name,
       department_id,
       salary,
       DENSE_RANK() OVER (
           PARTITION BY department_id
           ORDER BY salary DESC
       ) AS Department_Rank
FROM Employees;
SELECT employee_name,
       department_id,
       salary,
       SUM(salary) OVER (
           PARTITION BY department_id
           ORDER BY employee_id
           ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
       ) AS Running_Total
FROM Employees;

