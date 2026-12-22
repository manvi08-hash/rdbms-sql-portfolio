# Database Architectures

## 1. Introduction to Database Architecture

Database architecture describes how a database system is structured, how its components interact and how data is stored, managed and accessed.

It defines the arrangement of database servers, users, applications and communication between different system components.

A suitable database architecture helps improve performance, scalability, security and data management.

## 2. Types of Database Architecture

Database architecture is commonly classified into three types based on how users and applications interact with the database.

### 2.1 One-Tier Architecture

In one-tier architecture, the user, application and database are located on the same system.

The user directly interacts with the database without requiring a separate application server.

**Example:** A developer working with a database installed on their personal computer.

**Advantages:**
- Simple to set up and use.
- Suitable for local development and testing.
- No network communication is required.

**Limitations:**
- Limited scalability.
- Not suitable for large multi-user applications.
- Security and access management can be difficult.

### 2.2 Two-Tier Architecture

In two-tier architecture, the client application communicates directly with the database server.

It consists of two main layers:

1. **Client Layer:** Provides the user interface and sends database requests.
2. **Database Server Layer:** Stores data and processes database queries.

**Example:** A desktop application connected directly to a MySQL database server.

**Advantages:**
- Simple client-server communication.
- Suitable for small and medium-sized applications.
- Easier to develop than more complex architectures.

**Limitations:**
- Performance may decrease with many users.
- Direct database access requires careful security management.
- Application maintenance can become difficult as the system grows.

### 2.3 Three-Tier Architecture

Three-tier architecture divides an application into three separate layers.

1. **Presentation Layer:** Provides the user interface through which users interact with the application.
2. **Application Layer:** Processes business logic and handles communication between the user interface and database.
3. **Database Layer:** Stores and manages application data.

**Example:** An online shopping application where users browse products, the application server processes orders and the database stores customer and product information.

**Advantages:**
- Better separation of responsibilities.
- Improved security because clients do not directly access the database.
- Easier maintenance and scalability.
- Suitable for large web applications.

**Limitations:**
- More complex to develop and manage.
- Requires additional server infrastructure.
- May involve higher maintenance costs.

## 3. Centralized Database Architecture

A centralized database stores and manages data at a single central location.

Users and applications access the database through a network or directly from the same system.

**Example:** A small organisation maintaining all employee records on one central database server.

**Advantages:**
- Easier database administration.
- Centralised security and access control.
- Data management and backup can be handled from one location.

**Limitations:**
- The central server can become a performance bottleneck.
- Server failure may affect all users.
- Scalability can be limited by central resources.

## 4. Distributed Database Architecture

A distributed database stores data across multiple interconnected locations or systems.

Although data is physically distributed, the system coordinates access and management so that users can work with the database.

**Example:** A bank operating branches in different cities and maintaining databases across multiple locations.

**Advantages:**
- Improved availability through multiple locations.
- Better support for geographically distributed users.
- Workloads can be distributed across different systems.
- Can support scalability.

**Limitations:**
- Complex administration and maintenance.
- Network failures can affect communication.
- Data consistency and transaction coordination can be challenging.
- Higher infrastructure and management costs.

## 5. Parallel Database Architecture

A parallel database system uses multiple processors, disks or computing resources to perform database operations simultaneously.

Its main objective is to improve query processing speed and handle large amounts of data efficiently.

### 5.1 Shared-Memory Architecture

In shared-memory architecture, multiple processors access a common main memory and storage system.

**Advantages:**
- Easy communication between processors.
- Shared memory allows quick data access.

**Limitations:**
- Shared memory can become a bottleneck.
- Scalability is limited by memory and system resources.

### 5.2 Shared-Disk Architecture

In shared-disk architecture, multiple processors have separate main memories but access a common disk storage system.

**Advantages:**
- Data can be accessed by different processors.
- Supports workload distribution.

**Limitations:**
- Shared storage can become a bottleneck.
- Coordination between processors is required.

### 5.3 Shared-Nothing Architecture

In shared-nothing architecture, each processor has its own memory and storage resources.

Processors communicate through a network.

**Advantages:**
- High scalability.
- Workload can be distributed across different nodes.
- Reduces competition for shared memory and storage.

**Limitations:**
- Data distribution requires careful planning.
- Communication between nodes can create network overhead.
- Query coordination can be complex.

## 6. Database Partitioning

Database partitioning is the process of dividing a large database table into smaller, manageable parts.

It helps improve data management and can improve query performance when queries access only the relevant partitions.

### 6.1 Horizontal Partitioning

Horizontal partitioning divides a table into smaller tables based on rows.

Each partition contains a different set of records but has the same columns.

**Example:** Dividing customer records based on city or region.

### 6.2 Vertical Partitioning

Vertical partitioning divides a table based on columns.

Different partitions contain different groups of columns, usually retaining a common key to connect related records.

**Example:** Storing basic employee information separately from employee salary details.

## 7. Database Replication

Database replication is the process of maintaining copies of data across multiple database servers.

It helps improve data availability, support read operations and provide backup options.

### Common Types of Replication

**1. Synchronous Replication**

Changes are coordinated with the replica systems before the transaction is considered complete according to the replication protocol.

It can provide stronger consistency but may increase transaction latency.

**2. Asynchronous Replication**

Changes are sent to replica systems after the primary system has committed them.

It can improve performance but replicas may temporarily contain older data.

## 8. Scalability in Database Systems

Scalability refers to the ability of a database system to handle increasing workloads by using additional resources.

### 8.1 Vertical Scaling

Vertical scaling means increasing the resources of an existing server.

Examples include:
- Increasing RAM.
- Adding more CPU capacity.
- Using faster storage devices.

### 8.2 Horizontal Scaling

Horizontal scaling means adding more servers or nodes to distribute database workloads.

Examples include:
- Adding database servers.
- Distributing data across multiple nodes.
- Using distributed database clusters.

## 9. Database Architecture in Cloud Computing

Cloud database architecture uses cloud-based infrastructure to store, manage and access data.

Cloud databases can provide flexible resources, remote access and managed database services.

Common deployment models include:

- **Public Cloud:** Database services are provided through shared cloud infrastructure.
- **Private Cloud:** Database infrastructure is dedicated to a particular organisation.
- **Hybrid Cloud:** Combines private infrastructure with public cloud services.

Examples of cloud database services include Amazon RDS, Google Cloud SQL and Azure SQL Database.

## 10. Practical Applications of Database Architectures

Different database architectures are used according to application requirements.

- Banking systems use distributed database systems to support operations across multiple locations.
- E-commerce platforms use multi-tier architectures to separate user interfaces, business logic and database operations.
- Large analytical systems use parallel processing to handle large datasets.
- Cloud applications use scalable database services to support changing workloads.
- Enterprise applications use replication and partitioning to improve availability and data access.

## 11. Key Takeaways

- Database architecture defines the structure and interaction of database components.
- One-tier, two-tier and three-tier architectures describe different application structures.
- Centralized databases store data at a central location.
- Distributed databases manage data across multiple locations.
- Parallel databases use multiple computing resources for faster processing.
- Shared-memory, shared-disk and shared-nothing are major parallel architectures.
- Partitioning divides large tables into smaller parts.
- Replication maintains copies of data across database servers.
- Vertical and horizontal scaling help databases handle growing workloads.
- Cloud database architecture provides flexible and remote database services.

