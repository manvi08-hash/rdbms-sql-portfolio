```sql
-- =====================================================
-- File: 04-SQL-Functions.sql
-- Topic: SQL Functions
-- Purpose: Working with aggregate, string, numeric
-- and date functions
-- =====================================================


-- 1. COUNT: Count total students

SELECT COUNT(*) AS Total_Students
FROM Students;


-- 2. SUM: Calculate total age of all students

SELECT SUM(Age) AS Total_Age
FROM Students;


-- 3. AVG: Calculate average age of students

SELECT AVG(Age) AS Average_Age
FROM Students;


-- 4. MIN: Find the minimum age

SELECT MIN(Age) AS Minimum_Age
FROM Students;


-- 5. MAX: Find the maximum age

SELECT MAX(Age) AS Maximum_Age
FROM Students;


-- 6. UPPER: Convert student names to uppercase

SELECT UPPER(Student_Name) AS Uppercase_Name
FROM Students;


-- 7. LOWER: Convert student names to lowercase

SELECT LOWER(Student_Name) AS Lowercase_Name
FROM Students;


-- 8. LENGTH: Find the length of student names

SELECT Student_Name, LENGTH(Student_Name) AS Name_Length
FROM Students;


-- 9. CONCAT: Combine student name and city

SELECT CONCAT(Student_Name, ' - ', City) AS Student_Details
FROM Students;


-- 10. ROUND: Round the average age to two decimal places

SELECT ROUND(AVG(Age), 2) AS Rounded_Average_Age
FROM Students;


-- 11. CURRENT_DATE: Display the current date

SELECT CURRENT_DATE AS Today;


-- 12. CURRENT_TIMESTAMP: Display current date and time

SELECT CURRENT_TIMESTAMP AS Current_Date_Time;


-- 13. YEAR: Extract the year from a date

SELECT YEAR(CURRENT_DATE) AS Current_Year;


-- 14. MONTH: Extract the month from a date

SELECT MONTH(CURRENT_DATE) AS Current_Month;
```
