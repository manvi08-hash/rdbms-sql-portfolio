# Relational Database Design

## 1. Introduction to the Relational Database Model

The Relational Database Model is a way of organising data into tables, also known as relations. Each table stores information about a particular subject, and tables can be connected using common columns.

This model was introduced by **E. F. Codd in 1970** and is widely used in modern database management systems such as MySQL, PostgreSQL and Oracle.

For example, a college database may contain separate tables for students and courses. These tables can be connected using a common field called `Course_ID`.

## 2. Basic Terminology of the Relational Model

The relational model uses some important terms:

- **Relation:** A table that stores related data.
- **Tuple:** A single row in a table representing one record.
- **Attribute:** A column that represents a particular property of the data.
- **Domain:** The set of valid values that an attribute can contain.
- **Degree:** The total number of attributes (columns) in a relation.
- **Cardinality:** The total number of tuples (rows) in a relation.
- **NULL:** A special value representing missing, unknown or unavailable information.

## 3. Structure of a Relational Database

Consider the following example of a student database.

### Students Table

| Student_ID | Student_Name | Course_ID |
|---|---|---|
| 101 | Aman | C01 |
| 102 | Riya | C02 |
| 103 | Rahul | C01 |

### Courses Table

| Course_ID | Course_Name |
|---|---|
| C01 | MCA |
| C02 | MBA |

In this example:

- `Student_ID` uniquely identifies each student.
- `Course_ID` connects the Students and Courses tables.
- The Students table contains three records and three attributes.
- The Courses table stores course information separately.

This structure helps organise information and reduces unnecessary duplication.

## 4. Keys in Relational Database

Keys are attributes or combinations of attributes used to identify records and establish relationships between tables.

### 4.1 Super Key

A Super Key is any attribute or combination of attributes that can uniquely identify a record in a table.

Example: In the Students table, `Student_ID` is a Super Key. A combination of `Student_ID` and `Student_Name` can also act as a Super Key.

### 4.2 Candidate Key

A Candidate Key is a minimal Super Key. It uniquely identifies a record and does not contain unnecessary attributes.

A table can have more than one Candidate Key.

### 4.3 Primary Key

A Primary Key is the Candidate Key selected to uniquely identify each record in a table.

Important properties:
- It must contain unique values.
- It cannot contain NULL values.
- A table can have only one Primary Key, which may contain multiple columns.

Example: `Student_ID` in the Students table.

### 4.4 Alternate Key

Candidate Keys that are not selected as the Primary Key are called Alternate Keys.

### 4.5 Foreign Key

A Foreign Key is an attribute or combination of attributes that refers to a key in another table, usually its Primary Key.

Example: `Course_ID` in the Students table refers to `Course_ID` in the Courses table.

It helps establish relationships between tables and maintain referential integrity.

### 4.6 Composite Key

A Composite Key consists of two or more attributes that together uniquely identify a record.

Example: In an Enrolment table, the combination of `Student_ID` and `Course_ID` can identify a particular student-course enrolment.

## 5. Relationships in Relational Databases

Relationships describe how records in different tables are connected.

### 5.1 One-to-One Relationship (1:1)

One record in a table is associated with only one record in another table, and vice versa.

Example: One person has one passport record.

### 5.2 One-to-Many Relationship (1:M)

One record in a table can be associated with multiple records in another table.

Example: One department can have many employees, but each employee belongs to one department.

### 5.3 Many-to-Many Relationship (M:N)

Multiple records in one table can be associated with multiple records in another table.

Example: A student can enrol in multiple courses, and each course can have multiple students.

A Many-to-Many relationship is generally implemented using a separate junction table.

## 6. Integrity Constraints

Integrity constraints are rules used to maintain the accuracy and reliability of data in a database.

### 6.1 Domain Constraint

It ensures that an attribute contains values from a valid domain.

Example: An Age column should contain valid numeric values.

### 6.2 Entity Integrity

It ensures that the Primary Key of a table is unique and cannot contain NULL values.

### 6.3 Referential Integrity

It ensures that a Foreign Key value matches an existing referenced key value in the related table, or is NULL where the database definition permits it.

Example: A student cannot be assigned a `Course_ID` that does not exist in the Courses table.

## 7. Database Schema and Instance

### Database Schema

A database schema defines the overall structure of a database. It includes tables, columns, data types, relationships and constraints.

Example: Defining a Students table with Student_ID, Student_Name and Course_ID.

### Database Instance

A database instance refers to the actual data stored in the database at a particular point in time.

**Difference:** Schema represents the database structure, while an instance represents the data currently stored in that structure.

## 8. Database Normalisation

Normalisation is the process of organising data into properly structured tables to reduce unnecessary duplication and avoid data-related problems.

It helps maintain data consistency and makes database management easier.

### 8.1 First Normal Form (1NF)

A table is in 1NF when:
- Each column contains atomic (single) values.
- There are no repeating groups or multiple values in a single cell.
- Each record can be uniquely identified.

### 8.2 Second Normal Form (2NF)

A table is in 2NF when:
- It is already in 1NF.
- Every non-key attribute depends on the whole candidate key, not just a part of a composite candidate key.

This removes partial dependency.

### 8.3 Third Normal Form (3NF)

A table is in 3NF when:
- It is already in 2NF.
- Non-key attributes do not depend transitively on a candidate key.

This removes transitive dependency.

## 9. Entity-Relationship (ER) Model

The Entity-Relationship Model is used to design a database by identifying entities, their attributes and the relationships between them.

Its main components are:

- **Entity:** A real-world object or concept, such as Student, Employee or Course.
- **Attribute:** A property of an entity, such as Student_ID or Student_Name.
- **Relationship:** An association between entities, such as a Student enrolling in a Course.

An ER diagram visually represents these components and helps plan the database structure before implementation.

## 10. Practical Importance of Relational Database Design

Relational database design is widely used in business applications because it provides a structured way to store and manage information.

Some common applications include:

- Banking systems for managing customer accounts and transactions.
- E-commerce platforms for managing customers, products and orders.
- Educational institutions for maintaining student and course records.
- Healthcare systems for organising patient and appointment information.
- Human Resource Management Systems for storing employee and department details.

A well-designed relational database improves data accuracy, reduces duplication and makes information easier to retrieve and maintain.

## 11. Key Takeaways

- The relational model stores data in tables called relations.
- Rows are called tuples, and columns are called attributes.
- Keys help identify records and connect tables.
- Relationships define how tables are associated.
- Integrity constraints maintain data accuracy and consistency.
- Normalisation reduces unnecessary data duplication.
- ER modelling helps plan database structure before implementation.

