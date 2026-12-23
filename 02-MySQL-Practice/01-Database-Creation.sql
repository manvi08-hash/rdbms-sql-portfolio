```sql
-- =====================================================
-- File: 01-Database-Creation.sql
-- Topic: Database and Table Creation
-- Purpose: Creating tables and understanding their structure
-- =====================================================


-- 1. Create the Students table

CREATE TABLE Students (
    Student_ID INT PRIMARY KEY,
    Student_Name VARCHAR(50) NOT NULL,
    Age INT,
    Course_ID VARCHAR(10),
    City VARCHAR(50)
);


-- 2. Create the Courses table

CREATE TABLE Courses (
    Course_ID VARCHAR(10) PRIMARY KEY,
    Course_Name VARCHAR(50) NOT NULL,
    Duration_Years INT
);


-- 3. Display all available tables

SHOW TABLES;


-- 4. View the structure of the Students table

DESCRIBE Students;


-- 5. View the structure of the Courses table

DESCRIBE Courses;


-- 6. Display the complete creation statement of Students

SHOW CREATE TABLE Students;


-- 7. Display the complete creation statement of Courses

SHOW CREATE TABLE Courses;
```
