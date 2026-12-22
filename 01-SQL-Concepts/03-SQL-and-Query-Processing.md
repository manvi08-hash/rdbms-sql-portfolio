# SQL and Query Processing

## 1. Introduction to SQL

SQL (Structured Query Language) is a standard language used to communicate with relational database management systems (RDBMS).

It allows users to create databases, store data, retrieve information, update records and control access to data.

SQL is widely used in database systems such as MySQL, PostgreSQL, Oracle and Microsoft SQL Server.

## 2. Categories of SQL Commands

SQL commands are divided into different categories based on their purpose.

### 2.1 Data Definition Language (DDL)

DDL commands are used to define and modify the structure of database objects such as tables.

Common DDL commands:

- `CREATE`: Creates a new database or table.
- `ALTER`: Modifies the structure of an existing table.
- `DROP`: Deletes a database object.
- `TRUNCATE`: Removes all records from a table while keeping its structure.

Example:

```sql
CREATE TABLE Students (
    Student_ID INT PRIMARY KEY,
    Student_Name VARCHAR(50),
    Age INT
);
```

### 2.2 Data Manipulation Language (DML)

DML commands are used to insert, modify and delete records in a table.

Common DML commands:

- `INSERT`: Adds new records.
- `UPDATE`: Modifies existing records.
- `DELETE`: Removes records.

Example:

```sql
INSERT INTO Students (Student_ID, Student_Name, Age)
VALUES (101, 'Aman', 22);
```

### 2.3 Data Query Language (DQL)

DQL is used to retrieve information from database tables.

The main command is `SELECT`.

Example:

```sql
SELECT * FROM Students;
```

This query retrieves all columns and records from the Students table.

### 2.4 Data Control Language (DCL)

DCL commands manage user permissions and database access.

Common commands:

- `GRANT`: Provides permissions to users.
- `REVOKE`: Removes previously granted permissions.

### 2.5 Transaction Control Language (TCL)

TCL commands manage database transactions.

Common commands:

- `COMMIT`: Saves transaction changes permanently.
- `ROLLBACK`: Reverses uncommitted changes.
- `SAVEPOINT`: Creates a point within a transaction to which changes can be rolled back.

## 3. Basic SQL Query Structure

The SELECT statement is used to retrieve data from a database.

General syntax:

```sql
SELECT column_name
FROM table_name
WHERE condition;
```

Example:

```sql
SELECT Student_Name, Age
FROM Students
WHERE Age > 20;
```

This query displays the names and ages of students whose age is greater than 20.

## 4. SQL Clauses

SQL clauses help filter, group and organise query results.

### 4.1 WHERE

The WHERE clause filters records based on a specified condition.

```sql
SELECT * FROM Students
WHERE Age > 20;
```

### 4.2 ORDER BY

The ORDER BY clause sorts query results in ascending or descending order.

```sql
SELECT * FROM Students
ORDER BY Age DESC;
```

### 4.3 GROUP BY

The GROUP BY clause groups records that have the same values in selected columns.

```sql
SELECT Course_ID, COUNT(*) AS Total_Students
FROM Students
GROUP BY Course_ID;
```

### 4.4 HAVING

The HAVING clause filters grouped results based on a condition.

```sql
SELECT Course_ID, COUNT(*) AS Total_Students
FROM Students
GROUP BY Course_ID
HAVING COUNT(*) > 1;
```

### 4.5 DISTINCT

The DISTINCT keyword removes duplicate values from the query result.

```sql
SELECT DISTINCT Course_ID
FROM Students;
```

## 5. SQL Operators and Functions

### 5.1 Comparison Operators

Comparison operators compare values and return results based on conditions.

Common operators:

- `=` Equal to
- `!=` or `<>` Not equal to
- `>` Greater than
- `<` Less than
- `>=` Greater than or equal to
- `<=` Less than or equal to

### 5.2 Logical Operators

Logical operators combine multiple conditions.

- `AND`: All conditions must be true.
- `OR`: At least one condition must be true.
- `NOT`: Reverses a condition.

### 5.3 Aggregate Functions

Aggregate functions perform calculations on a group of records and return a single result.

- `COUNT()`: Counts records.
- `SUM()`: Calculates the total.
- `AVG()`: Calculates the average.
- `MIN()`: Finds the minimum value.
- `MAX()`: Finds the maximum value.

Example:

```sql
SELECT AVG(Age) AS Average_Age
FROM Students;
```

### 5.4 String and Date Functions

SQL also provides functions to work with text and date values.

Examples include:

- `UPPER()`: Converts text to uppercase.
- `LOWER()`: Converts text to lowercase.
- `LENGTH()`: Returns the length of a string.
- `CURRENT_DATE`: Returns the current date.

Function names and supported syntax may vary between database systems.

## 6. SQL Joins

Joins are used to retrieve related information from two or more tables.

Consider the Students and Courses tables.

### 6.1 INNER JOIN

Returns only records that have matching values in both tables.

```sql
SELECT Students.Student_Name, Courses.Course_Name
FROM Students
INNER JOIN Courses
ON Students.Course_ID = Courses.Course_ID;
```

### 6.2 LEFT JOIN

Returns all records from the left table and matching records from the right table. If there is no match, the right-side columns contain NULL.

```sql
SELECT Students.Student_Name, Courses.Course_Name
FROM Students
LEFT JOIN Courses
ON Students.Course_ID = Courses.Course_ID;
```

### 6.3 RIGHT JOIN

Returns all records from the right table and matching records from the left table.

```sql
SELECT Students.Student_Name, Courses.Course_Name
FROM Students
RIGHT JOIN Courses
ON Students.Course_ID = Courses.Course_ID;
```

### 6.4 CROSS JOIN

Returns the Cartesian product of two tables, combining every row from the first table with every row from the second table.

```sql
SELECT Students.Student_Name, Courses.Course_Name
FROM Students
CROSS JOIN Courses;
```

## 7. Subqueries

A subquery is a query written inside another SQL query. It is used when the result of one query is required by another query.

Example:

```sql
SELECT Student_Name
FROM Students
WHERE Age > (
    SELECT AVG(Age)
    FROM Students
);
```

This query finds students whose age is greater than the average age of all students.

## 8. Views in SQL

A view is a virtual table based on the result of an SQL query. It does not normally store the underlying data separately.

Views help simplify complex queries and control which data users can access.

Example:

```sql
CREATE VIEW Student_Details AS
SELECT Student_ID, Student_Name
FROM Students;
```

To retrieve data from the view:

```sql
SELECT * FROM Student_Details;
```

## 9. Introduction to Query Processing

Query processing is the process through which a database management system interprets and executes an SQL query to retrieve or modify data.

When a user submits a query, the DBMS processes it through different stages.

### Main Stages of Query Processing

**1. Parsing and Translation**

The DBMS checks the SQL query for syntax errors and converts it into an internal representation.

**2. Query Optimisation**

The DBMS examines different ways to execute the query and selects an efficient execution plan.

**3. Query Evaluation**

The selected execution plan is carried out to retrieve or modify the required data.

## 10. Query Optimisation

Query optimisation is the process of selecting an efficient way to execute a database query.

The main objective is to reduce execution time and resource usage.

Common optimisation techniques include:

- Using indexes to retrieve records efficiently.
- Avoiding unnecessary columns in SELECT statements.
- Applying filters to reduce the number of records processed.
- Choosing efficient join methods.
- Reducing unnecessary sorting and data processing.

Example:

Instead of retrieving all columns:

```sql
SELECT * FROM Students;
```

Retrieve only the required columns:

```sql
SELECT Student_Name
FROM Students;
```

This can reduce unnecessary data retrieval.

## 11. Query Execution

Query execution is the stage where the DBMS follows the selected execution plan and performs the required database operations.

It may involve:

- Reading records from tables.
- Applying filtering conditions.
- Performing joins.
- Sorting and grouping data.
- Returning the final result.

The actual execution method depends on the query, available indexes, database statistics and the database system.

## 12. Embedded SQL

Embedded SQL refers to SQL statements written inside a program developed using another programming language, such as C or Java.

It allows applications to interact with databases and perform operations such as retrieving, inserting and updating records.

## 13. Practical Importance of SQL and Query Processing

SQL is widely used in business and technology environments.

Common applications include:

- Retrieving customer and sales information.
- Managing employee and payroll records.
- Analysing business performance.
- Generating reports from large databases.
- Managing transactions in banking and e-commerce systems.
- Supporting business intelligence and data analytics.

Understanding query processing and optimisation helps developers and analysts write efficient queries and work with databases effectively.

## 14. Key Takeaways

- SQL is used to communicate with relational databases.
- DDL, DML, DQL, DCL and TCL represent different categories of SQL commands.
- SELECT retrieves information from database tables.
- WHERE, GROUP BY, HAVING and ORDER BY help organise query results.
- Joins combine related information from multiple tables.
- Subqueries allow one query to use the result of another query.
- Views provide a virtual representation of selected data.
- Query processing involves parsing, optimisation and execution.
- Query optimisation improves database query efficiency.

