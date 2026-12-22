# Advanced Database Models

## 1. Introduction to Advanced Database Models

Traditional relational databases organise data into tables containing rows and columns. However, some applications require more complex data structures and relationships.

Advanced database models extend traditional database concepts to support complex objects, user-defined data types, multimedia information and semi-structured data.

Some important advanced database models include:

- Object-Oriented Database Model
- Object-Relational Database Model
- XML Database Model

## 2. Object-Oriented Database Management System (OODBMS)

An Object-Oriented Database Management System stores and manages data in the form of objects, similar to object-oriented programming languages.

An object contains both data and the operations that can be performed on that data.

OODBMS combines database management with object-oriented programming concepts.

### 2.1 Main Features of OODBMS

**1. Object Identity**

Each object has a unique identity that distinguishes it from other objects, even if their data values are identical.

**2. Encapsulation**

Encapsulation combines data and related methods within an object. It also controls how the object's data can be accessed.

**3. Inheritance**

Inheritance allows one class to acquire the properties and methods of another class.

**4. Classes and Objects**

A class defines the structure and behaviour of objects. An object is an individual instance of a class.

**5. Persistence**

Persistence means that objects can remain stored in the database even after the application that created them has stopped running.

### 2.2 Example of OODBMS

Consider a university database that stores student information.

A Student class may contain:

- Student_ID
- Student_Name
- Course
- Methods to update or display student details

Each student is represented as an object created from the Student class.

The database stores these objects and their relationships.

### 2.3 Advantages of OODBMS

- Supports complex data structures.
- Works well with object-oriented programming languages.
- Supports inheritance and encapsulation.
- Reduces the need to convert application objects into relational tables.

### 2.4 Limitations of OODBMS

- Object database standards and implementations are less widely adopted than relational databases.
- Integration with traditional relational systems can be difficult.
- Database design and maintenance may require specialised knowledge.

## 3. Object-Oriented Database Concepts

Some important concepts used in object-oriented databases are:

**1. Object:** An entity that contains data and related behaviour.

**2. Class:** A blueprint that defines the attributes and methods of objects.

**3. Object Identifier (OID):** A unique identifier assigned to an object.

**4. Method:** An operation or function associated with an object.

**5. Type Hierarchy:** An arrangement of types in which one type can inherit characteristics from another type.

**6. Persistent Objects:** Objects whose data remains stored and available beyond the execution of a program.

These concepts help represent complex real-world entities in database systems.

## 4. Object-Relational Database Management System (ORDBMS)

An Object-Relational Database Management System combines the traditional relational model with selected object-oriented features.

It stores data in tables while also supporting advanced features such as user-defined types, complex data structures and inheritance in some implementations.

ORDBMS provides a bridge between relational databases and object-oriented data representation.

### 4.1 Main Features of ORDBMS

- Supports traditional tables, rows and columns.
- Allows user-defined data types.
- Supports complex and structured data.
- May support inheritance and references.
- Extends SQL to work with advanced data types and operations.

### 4.2 Example of ORDBMS

Consider a database used by a real estate company.

A property record may contain basic information such as Property_ID and Price, along with more complex information such as location details and geographical data.

An object-relational database can support these structured data types while retaining the relational table structure.

### 4.3 Advantages of ORDBMS

- Combines relational and object-oriented features.
- Supports complex data types.
- Maintains compatibility with relational database concepts.
- Useful for applications that require both structured and complex data.

### 4.4 Limitations of ORDBMS

- More complex than a basic relational database.
- Advanced features may differ between database systems.
- Requires additional design and management knowledge.

## 5. Difference Between OODBMS and ORDBMS

| Basis | OODBMS | ORDBMS |
|---|---|---|
| Data Storage | Stores data as objects | Stores data mainly in relational tables |
| Data Model | Object-oriented model | Relational model with object-oriented extensions |
| Structure | Uses classes and objects | Uses tables and extended data types |
| SQL Support | May use object-oriented query mechanisms | Uses extended SQL |
| Main Focus | Object-based data management | Combining relational and object-oriented features |

## 6. XML Database Model

XML stands for Extensible Markup Language. It is used to represent and exchange structured data through tags.

An XML database is designed to store, manage and retrieve XML documents.

XML databases are useful when data has a hierarchical or semi-structured format.

### 6.1 Basic XML Structure

Example:

```xml
<student>
    <student_id>101</student_id>
    <name>Aman</name>
    <course>MCA</course>
</student>
```

In this example:

- `<student>` is the root element.
- `<student_id>`, `<name>` and `<course>` are child elements.
- The values represent information about a student.

### 6.2 Types of XML Databases

**1. Native XML Database**

A native XML database stores and manages XML documents directly using an XML-based data model.

It is designed to work with XML document structures and queries.

**2. XML-Enabled Database**

An XML-enabled database is a traditional database system that provides features to store, retrieve or exchange XML data.

It may convert relational data into XML and XML documents into relational structures.

### 6.3 Advantages of XML Databases

- Supports hierarchical data structures.
- Useful for exchanging data between different applications.
- Can handle semi-structured information.
- Supports flexible document structures.

### 6.4 Limitations of XML Databases

- XML documents can be larger than equivalent compact data formats.
- Complex queries may require additional processing.
- Managing large XML documents can require more storage and resources.

## 7. XML Query Processing

XML query processing refers to retrieving and manipulating information stored in XML documents.

Different query languages are used to work with XML data.

### 7.1 XPath

XPath is used to navigate through elements and attributes in an XML document.

Example:

```xpath
/student/name
```

This expression selects the name element inside the student element.

### 7.2 XQuery

XQuery is a query language used to retrieve and manipulate information from XML documents.

It supports filtering, sorting and extracting XML data.

Example:

```xquery
for $s in doc("students.xml")/students/student
where $s/course = "MCA"
return $s/name
```

This query retrieves the names of students enrolled in MCA.

### 7.3 Other XML Query Languages

Some other XML query languages and approaches include:

- **XML-QL:** A query language designed for retrieving information from XML documents.
- **Lorel:** A query language developed for querying semi-structured data.
- **Quilt:** An early XML query language that influenced the development of XQuery.
- **XQL:** An XML query language used to select and retrieve information from XML structures.

## 8. SQL and XML

Relational database systems can also work with XML data.

SQL-based database systems may provide functions to:

- Store XML documents.
- Generate XML from relational records.
- Extract information from XML data.
- Query XML elements and attributes.

This allows organisations to use relational database systems while working with XML-based information.

## 9. Applications of Advanced Database Models

Advanced database models are useful in applications that require complex data structures and specialised data management.

Common applications include:

- **Engineering and Design:** Managing complex objects and design information.
- **Healthcare:** Representing detailed medical records and structured clinical information.
- **Geographical Information Systems:** Managing location-based and spatial data.
- **E-commerce:** Exchanging product and transaction information between applications.
- **Web Applications:** Managing XML-based documents and data exchange.
- **Scientific Applications:** Storing complex research data and structured information.

## 10. Key Takeaways

- Advanced database models support data structures beyond traditional relational tables.
- OODBMS stores information as objects.
- Object identity, encapsulation and inheritance are important object-oriented concepts.
- ORDBMS combines relational database features with object-oriented extensions.
- XML is used to represent structured and semi-structured information.
- Native XML databases store XML documents directly.
- XML-enabled databases provide XML support within traditional database systems.
- XPath navigates XML documents, while XQuery retrieves and manipulates XML data.

