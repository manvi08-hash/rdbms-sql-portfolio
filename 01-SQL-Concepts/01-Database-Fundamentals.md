# 01. Database Fundamentals

## 1. Introduction to Database

A database is an organized collection of related data that is stored electronically. It allows users to store, manage, search, update, and retrieve information whenever required.

In simple words, a database helps us keep information in one organized place instead of managing it through separate files or documents.

**Example:**

A college database may store information about:
- Students
- Teachers
- Courses
- Attendance
- Examination results
- Fees

All this information can be stored and managed systematically.

## 2. Why Do We Need Databases?

Organizations generate and use a large amount of data every day. Managing this data manually or through separate files can become difficult.

Databases help solve these problems.

**Major reasons for using databases:**

1. **Organized Data:** Information is stored in a structured way, making it easier to manage.
2. **Easy Data Retrieval:** Users can quickly search and access required information.
3. **Reduced Data Redundancy:** Unnecessary duplication of data can be minimized.
4. **Data Consistency:** Updates can be managed so that information remains consistent.
5. **Data Security:** Access can be controlled through user permissions.
6. **Data Sharing:** Multiple authorized users can access the database.
7. **Backup and Recovery:** Data can be backed up and restored in case of system failure.

## 3. What is a DBMS?

A Database Management System (DBMS) is software that allows users to create, store, organize, update, and retrieve data from a database.

It acts as an interface between users or applications and the stored data.

**Examples of DBMS:**
- MySQL
- Oracle Database
- Microsoft SQL Server
- PostgreSQL
- Microsoft Access

**Example:**

A college may use a DBMS to manage student records. When a student updates their contact number, the DBMS helps update the stored information.

### 3.1 Main Functions of a DBMS

- Data Storage: Stores data in an organized manner.
- Data Retrieval: Helps users find required information.
- Data Modification: Allows inserting, updating, and deleting records.
- Security Management: Controls who can access the data.
- Integrity Management: Maintains the accuracy and correctness of data.
- Backup and Recovery: Helps recover data after failures.
- Concurrency Control: Manages access when multiple users work with the database simultaneously.

## 4. DBMS vs File System

Before DBMS software became widely used, organizations often stored information in separate files. This approach created several problems.

| File System | DBMS |
|---|---|
| Data is stored in separate files. | Data is managed through a database. |
| Data duplication can be high. | Redundancy can be controlled. |
| Data sharing is difficult. | Multiple users can share data. |
| Security controls are limited. | Access permissions can be managed. |
| Data retrieval may be difficult. | Data can be retrieved using queries. |
| Backup and recovery may require manual effort. | Backup and recovery features are available. |

**Example:** If student details are stored in separate Excel files across different departments, the same information may be repeated. A DBMS can help maintain a common and organized database.

## 5. Applications of Database Systems

Databases are used in almost every industry where information needs to be stored and managed.

| Industry | Database Applications |
|---|---|
| Banking | Customer accounts, transactions and payments |
| Education | Student records, attendance and results |
| Healthcare | Patient records, appointments and reports |
| E-commerce | Products, customers and orders |
| Airlines | Flight schedules and ticket bookings |
| Telecommunications | Customer details and call records |
| Human Resources | Employee records, payroll and attendance |

### 5.1 Database Application Architectures

Database applications can be organized using different client-server architectures.

**Personal Database**

A personal database is designed for an individual user. It is generally used on a personal computer.

Example: A small personal expense database.

**Two-Tier Client-Server Architecture**

In a two-tier architecture, the client application communicates directly with the database server.

- Client: Provides the user interface.
- Database Server: Stores and manages the data.

Example: A desktop application directly connected to a database server.

**Multi-Tier Client-Server Architecture**

In a multi-tier architecture, an additional application layer works between the client and the database server.

The three main layers are:

1. Presentation Layer: The interface used by the user.
2. Application Layer: Processes requests and business logic.
3. Database Layer: Stores and manages information.

Example: An online shopping website where users interact with the website, the application processes their requests, and the database stores customer and order details.

## 6. Different Types of DBMS

DBMS can be classified on the basis of different factors such as data model, number of users, number of locations, cost, and purpose.

### 6.1 Based on Data Models

A data model defines how data is organized, stored, and related within a database.

**1. Hierarchical Database Model**

- Organizes data in a tree-like structure.
- Each child record has only one parent.
- Supports one-to-many relationships.

Example: An organization where one department has multiple employees.

**2. Network Database Model**

- Organizes data through linked records.
- Supports many-to-many relationships.
- A record can have multiple parent and child records.

Example: Students enrolling in multiple courses, where each course can have multiple students.

**3. Relational Database Model**

- Stores data in tables consisting of rows and columns.
- Each row represents a record.
- Each column represents an attribute.
- Relationships between tables can be created using keys.

Example: A student table connected to a course table.

This model is widely used in modern database systems such as MySQL and PostgreSQL.

**4. Object-Relational Database Model**

- Combines relational database features with object-oriented concepts.
- Supports complex data types and objects.
- Useful when applications need to manage more complex information.

**5. Object-Oriented Database Model**

- Stores data in the form of objects.
- Combines database concepts with object-oriented programming.
- Supports concepts such as object identity, classes, and inheritance.

Useful for applications that manage complex objects.

### 6.2 Based on Number of Users

**Single-User DBMS:** Supports one user at a time.

**Multi-User DBMS:** Allows multiple users to access and work with the database simultaneously.

Example: A banking database accessed by different employees and customers.

### 6.3 Based on Number of Sites

**Centralized Database**

- The database is stored and managed at a single location.
- Data management is performed through one central system.
- Maintenance and administration can be easier.

**Distributed Database**

- Data is stored across multiple locations connected through a network.
- Different sites can manage parts of the database.
- It supports data access across different geographical locations.

Distributed databases can be:

- Homogeneous: All sites use the same DBMS software.
- Heterogeneous: Different sites may use different DBMS software.

### 6.4 Based on Cost

DBMS software can also be classified according to its cost.

- Open-Source DBMS: Available with an open-source licence. Example: MySQL and PostgreSQL.
- Commercial DBMS: Requires a paid licence or subscription. Example: Oracle Database and Microsoft SQL Server (commercial editions).

### 6.5 Based on Purpose

**General-Purpose DBMS**

Designed to support different types of applications and business requirements.

Example: MySQL and PostgreSQL.

**Special-Purpose DBMS**

Designed to perform a specific task or support a particular application.

Example: Database systems designed specifically for airline reservation or transaction-processing systems.

## 7. Centralized vs Distributed Database

| Centralized Database | Distributed Database |
|---|---|
| Data is stored at a single location. | Data is stored across multiple locations. |
| Managed through a central system. | Managed across connected database sites. |
| Administration can be simpler. | Administration can be more complex. |
| Depends heavily on the central location. | Data access can continue through other available sites, depending on system design. |
| Suitable for systems managed from one central location. | Useful for organizations operating across multiple locations. |

**Example:**

A small organization storing all its records on one central server uses a centralized database.

A large organization with branches in different cities may use a distributed database to manage data across multiple locations.

## 8. DBMS vs RDBMS

RDBMS stands for Relational Database Management System. It is a type of DBMS that follows the relational model and organizes data into tables.

| DBMS | RDBMS |
|---|---|
| Manages databases using different data models. | Uses the relational data model. |
| May use different structures to organize data. | Organizes data into tables. |
| Relationships depend on the database model. | Relationships are commonly managed using keys. |
| Relational rules are not required in every DBMS. | Supports relational principles and integrity constraints. |

**Examples:**

- DBMS: Hierarchical and network database systems.
- RDBMS: MySQL, PostgreSQL, Oracle Database and Microsoft SQL Server.

## 9. Key Terminology

| Term | Meaning |
|---|---|
| Data | Raw facts and figures. |
| Database | Organized collection of related data. |
| DBMS | Software used to manage databases. |
| RDBMS | DBMS based on the relational model. |
| Data Model | Defines how data is organized and related. |
| DBA | Database Administrator responsible for database management. |
| Database Client | Application or machine used to interact with a database server. |
| Database Server | System that runs database software and manages stored data. |
| Data Redundancy | Unnecessary repetition of the same data. |
| Data Integrity | Accuracy and consistency of stored data. |
| OLTP | Online Transaction Processing; handles frequent transactions such as payments and bookings. |

## 10. Practical Understanding

Consider an online shopping application.

When a customer places an order:

1. Customer details are stored in the customer database.
2. Product information is retrieved from the product database.
3. Order details are saved in the order database.
4. Payment information is processed.
5. The order status is updated.

A DBMS helps manage these operations and keeps the information organized.

## 11. Key Takeaways

- A database is an organized collection of related data.
- A DBMS is software used to manage databases.
- Databases help reduce redundancy and improve data security, consistency, and accessibility.
- Data models define how information is structured.
- DBMS can be classified using different criteria.
- Centralized and distributed databases differ mainly in how and where data is stored.
- RDBMS is based on the relational model and stores data in tables.
