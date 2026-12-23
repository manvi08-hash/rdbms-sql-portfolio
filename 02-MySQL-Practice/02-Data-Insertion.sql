```sql
-- =====================================================
-- File: 02-Data-Insertion.sql
-- Topic: Data Insertion and Manipulation
-- Purpose: Inserting, updating and deleting table records
-- =====================================================


-- 1. Insert records into the Students table

INSERT INTO Students (Student_ID, Student_Name, Age, Course_ID, City)
VALUES
(101, 'Aarav', 22, 'C01', 'Delhi'),
(102, 'Priya', 23, 'C02', 'Noida'),
(103, 'Rahul', 21, 'C01', 'Ghaziabad'),
(104, 'Neha', 24, 'C03', 'Gurugram'),
(105, 'Karan', 22, 'C02', 'Delhi');


-- 2. Insert records into the Courses table

INSERT INTO Courses (Course_ID, Course_Name, Duration_Years)
VALUES
('C01', 'MBA', 2),
('C02', 'MCA', 2),
('C03', 'BBA', 3);


-- 3. Display all records from Students

SELECT * FROM Students;


-- 4. Display all records from Courses

SELECT * FROM Courses;


-- 5. Update the city of a student

UPDATE Students
SET City = 'Meerut'
WHERE Student_ID = 103;


-- 6. Verify the updated record

SELECT * FROM Students
WHERE Student_ID = 103;


-- 7. Update the duration of a course

UPDATE Courses
SET Duration_Years = 2
WHERE Course_ID = 'C03';


-- 8. Verify the updated course

SELECT * FROM Courses
WHERE Course_ID = 'C03';


-- 9. Delete a student record

DELETE FROM Students
WHERE Student_ID = 105;


-- 10. Verify the deleted record

SELECT * FROM Students;
```
