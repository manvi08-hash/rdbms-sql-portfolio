```sql
-- =====================================================
-- File: 03-Basic-SQL-Queries.sql
-- Topic: Basic SQL Queries
-- Purpose: Retrieving, filtering and sorting records
-- =====================================================


-- 1. Display all records from Students

SELECT * FROM Students;


-- 2. Display specific columns from Students

SELECT Student_Name, City
FROM Students;


-- 3. Retrieve students from Delhi

SELECT *
FROM Students
WHERE City = 'Delhi';


-- 4. Retrieve students older than 21

SELECT *
FROM Students
WHERE Age > 21;


-- 5. Retrieve students whose age is 22 or above

SELECT *
FROM Students
WHERE Age >= 22;


-- 6. Retrieve students from Delhi or Noida

SELECT *
FROM Students
WHERE City IN ('Delhi', 'Noida');


-- 7. Retrieve students within a specific age range

SELECT *
FROM Students
WHERE Age BETWEEN 21 AND 23;


-- 8. Display unique cities

SELECT DISTINCT City
FROM Students;


-- 9. Sort students by age in ascending order

SELECT *
FROM Students
ORDER BY Age ASC;


-- 10. Sort students by age in descending order

SELECT *
FROM Students
ORDER BY Age DESC;


-- 11. Sort students by name alphabetically

SELECT *
FROM Students
ORDER BY Student_Name ASC;


-- 12. Display only the first three student records

SELECT *
FROM Students
LIMIT 3;
```
