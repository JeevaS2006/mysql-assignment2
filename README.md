# MySQL Employee Database – Data Querying and Analysis

## 📌 Project Overview

This project focuses on querying and analyzing employee data using **MySQL and SQL (Data Manipulation Language and Data Querying)**.

Building on the Employee Database created in the previous assignment, this project involves inserting employee records and performing various SQL queries to retrieve, filter, sort, group, and analyze employee information.

The project demonstrates the practical application of SQL concepts, including DISTINCT, WHERE, ORDER BY, LIMIT, aggregate functions, GROUP BY, HAVING, joins, and window functions.

The main objective is to extract meaningful information from relational databases and perform employee-related analysis as part of my journey as an **Aspiring Data Analyst**.

## 🎯 Project Objectives

- Populate database tables with employee, department, and location records.
- Retrieve unique values using DISTINCT.
- Use column aliases to improve query readability.
- Filter records using WHERE conditions and operators.
- Sort employee records using ORDER BY.
- Retrieve limited records using LIMIT.
- Perform calculations using aggregate functions.
- Group records using GROUP BY.
- Filter aggregated results using HAVING.
- Combine related tables using different JOIN operations.
- Apply window functions to rank employees and calculate running totals.
- Develop practical SQL querying and analytical skills.

## 🛠️ Tools and Technologies

| Tool / Technology | Purpose |
|---|---|
| MySQL | Database management and querying |
| MySQL Workbench | SQL query execution |
| SQL | Data insertion, retrieval, and analysis |
| DML | Inserting employee records |
| DQL | Retrieving and analyzing data |
| GitHub | Project documentation and portfolio management |

## 🗄️ Database Structure

**Database Name:** `employee`

The project uses three related tables:

### 1. Departments

Stores department information.

| Column Name | Description |
|---|---|
| department_id | Unique department identifier |
| department_name | Name of the department |

### 2. Location

Stores organizational location information.

| Column Name | Description |
|---|---|
| location_id | Unique location identifier |
| location_name | Name of the location |

### 3. Employees

Stores employee information and department and location references.

| Column Name | Description |
|---|---|
| employee_id | Unique employee identifier |
| employee_name | Employee name |
| gender | Employee gender |
| age | Employee age |
| hire_date | Employee joining date |
| designation | Employee job designation |
| salary | Employee salary |
| department_id | Department reference |
| location_id | Location reference |

## 🔄 SQL Concepts and Tasks Implemented

### 1. Data Insertion (INSERT)

- Inserted department records into the Departments table.
- Inserted location records into the Location table.
- Populated the Employees table with employee information.
- Maintained foreign key relationships while inserting records.

### 2. DISTINCT Values

Used DISTINCT to retrieve unique salary values from the Employees table.

**Concept:** Eliminating duplicate values from query results.

### 3. Column Aliases (AS)

Used aliases to rename columns in query results.

- `age` → `Employee_Age`
- `salary` → `Employee_Salary`

**Concept:** Improving query readability by providing meaningful column names.

### 4. WHERE Clause and Operators

Applied filtering conditions to retrieve specific employee records.

Tasks included:

- Retrieving employees earning more than ₹50,000 and hired before January 1, 2016.
- Identifying employees with missing designations.
- Updating missing designations to `Data Scientist`.

**Concepts:** WHERE, AND, IS NULL, UPDATE.

### 5. Sorting and Limiting Data

**ORDER BY**
- Sorted employees by department ID in ascending order.
- Sorted salaries in descending order.

**LIMIT**
- Retrieved the first five employees hired in 2018.

**Concepts:** ORDER BY, ASC, DESC, LIMIT.

### 6. Aggregate Functions

Used aggregate functions to calculate important employee statistics.

Tasks included:

- Calculating the total salary expenditure in the Finance department.
- Finding the minimum age among all employees.

**Functions Used:**
- SUM()
- MIN()

### 7. GROUP BY

Grouped employee records to perform department, location, and designation-level analysis.

Tasks included:

- Finding the maximum salary for each location.
- Calculating the average salary for designations containing the word 'Analyst'.

**Functions and Clauses Used:**
- GROUP BY
- MAX()
- AVG()
- LIKE

### 8. HAVING Clause

Applied conditions to grouped data.

Tasks included:

- Identifying departments with fewer than three employees.
- Finding locations with female employees whose average age is below 30.

**Concepts:** GROUP BY, HAVING, COUNT(), AVG(), WHERE.

### 9. SQL Joins

Used different JOIN operations to retrieve related information from multiple tables.

#### INNER JOIN
- Retrieved employee names, designations, and department names.
- Displayed employees assigned to departments.

#### LEFT JOIN
- Retrieved all departments along with their employee counts.
- Included departments with no employees.

#### RIGHT JOIN
- Retrieved all locations and their assigned employees.
- Displayed NULL when no employee was assigned to a location.

#### CROSS JOIN
- Generated all possible combinations of departments and locations.

#### SELF JOIN
- Identified pairs of employees working in the same department.
- Excluded comparisons of employees with themselves.

**Concept:** Combining related information across multiple tables.

### 10. Window Functions

Applied SQL window functions to perform advanced employee salary analysis.

#### RANK()
Ranked employees based on their salaries.

**Purpose:** Identify employee salary rankings while allowing gaps in ranking when salaries are tied.

#### DENSE_RANK()
Ranked employees by salary within each department.

**Purpose:** Compare salary rankings department-wise without skipping rank numbers for tied salaries.

#### Running Total Salary
Calculated the cumulative salary within each department.

**Purpose:** Understand cumulative salary expenditure across employees within each department.

**Window Functions Used:**
- RANK()
- DENSE_RANK()
- SUM() OVER()
- PARTITION BY
- ORDER BY

## 📊 Key Analysis Areas

This project focuses on analyzing employee information through SQL queries.

| Analysis Area | Business Purpose |
|---|---|
| Salary Analysis | Identify salary distributions and maximum salaries |
| Employee Age Analysis | Understand employee age patterns |
| Department Analysis | Examine employee distribution across departments |
| Location Analysis | Analyze employees across organizational locations |
| Designation Analysis | Compare average salaries across job roles |
| Employee Ranking | Identify salary rankings within the organization |
| Salary Expenditure | Calculate department-wise salary expenditure |

## 📚 Key Learning Outcomes

Through this project, I gained practical experience in:

- Inserting records into relational database tables.
- Retrieving unique values using DISTINCT.
- Filtering records using WHERE conditions.
- Updating missing data using UPDATE.
- Using aliases to improve query readability.
- Sorting and limiting query results.
- Applying aggregate functions such as SUM(), MIN(), MAX(), AVG(), and COUNT().
- Grouping records using GROUP BY.
- Filtering grouped results using HAVING.
- Combining tables using INNER, LEFT, RIGHT, and CROSS JOIN.
- Performing SELF JOIN operations.
- Applying RANK() and DENSE_RANK() window functions.
- Calculating running totals using window functions.
- Analyzing structured employee data using SQL.

## 📁 Project Structure

The repository is organized as follows:

```text
MySQL-Employee-Data-Querying/
│
├── README.md
│
├── SQL/
│   ├── 01_Data_Insertion.sql
│   ├── 02_Distinct_and_Aliases.sql
│   ├── 03_Where_and_Operators.sql
│   ├── 04_Order_By_and_Limit.sql
│   ├── 05_Aggregate_Functions.sql
│   ├── 06_Group_By_and_Having.sql
│   ├── 07_SQL_Joins.sql
│   └── 08_Window_Functions.sql
│
└── Screenshots/
    ├── Data_Insertion.png
    ├── Filtering_and_Sorting.png
    ├── Aggregate_Results.png
    ├── Joins_Results.png
    └── Window_Functions.png
```

*Note: Update the folder and file names according to the actual files uploaded to your repository.*

## 🏁 Conclusion

This project provided hands-on experience in querying and analyzing employee information using MySQL.

By applying filtering, sorting, aggregation, grouping, joins, and window functions, I developed a better understanding of how SQL can be used to extract meaningful insights from relational databases.

The project strengthened my SQL querying skills and analytical thinking, providing a strong foundation for working with real-world datasets as an **Aspiring Data Analyst**.

## 👨‍💻 About Me

**Jeeva S**

Aspiring Data Analyst

### Technical Skills

- SQL
- MySQL
- Microsoft Excel
- Power BI
- Python
- Data Cleaning
- Data Analysis
- Data Visualization
- Business Intelligence

---

⭐ Thank you for visiting my GitHub repository!
