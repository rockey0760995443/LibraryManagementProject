
# Library Management System

## Description
This project is a simple Library Management System implemented using MySQL. It includes tables to manage authors, books, members, loans, and staff. The schema is designed with appropriate primary and foreign key constraints to maintain data integrity and relationships between entities.

## How to run / setup
1. Install MySQL Server and MySQL Workbench (or use any MySQL client).
2. Create a new database (e.g., `librarydb`):
   ```sql
   CREATE DATABASE librarydb;
   USE librarydb;
   ```
3. Import the `library_management.sql` file into your MySQL environment:
   ```sh
   mysql -u yourusername -p librarydb < library_management.sql
   ```
4. You can now query the database tables and manage the library data.

## ERD Diagram
![ERD](ERD.png)
