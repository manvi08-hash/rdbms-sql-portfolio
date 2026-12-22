```sql
-- =====================================================
-- File: 01-Database-and-Table-Creation.sql
-- Topic: Database and Table Creation
-- Purpose: Creating a database and defining tables
-- =====================================================


-- 1. Create a database

CREATE DATABASE IF NOT EXISTS CollegeDB;


-- 2. Select the database

USE CollegeDB;


-- 3. Create the Students table

CREATE TABLE IF NOT EXISTS Students (
    Student_ID INT PRIMARY KEY,
    Student_Name VARCHAR(50) NOT NULL,
    Age INT,
    Course_ID VARCHAR(10),
    City VARCHAR(50)
);


-- 4. Create the Courses table

CREATE TABLE IF NOT EXISTS Courses (
    Course_ID VARCHAR(10) PRIMARY KEY,
    Course_Name VARCHAR(50) NOT NULL,
    Duration_Years INT
);


-- 5. Display all available databases

SHOW DATABASES;


-- 6. Display tables in the selected database

SHOW TABLES;


-- 7. View the structure of the Students table

DESCRIBE Students;


-- 8. View the structure of the Courses table

DESCRIBE Courses;


-- 9. Display the complete table creation statement

SHOW CREATE TABLE Students;
```
