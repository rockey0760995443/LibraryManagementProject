-- library_management.sql
-- Library Management System Database Schema
-- This script creates tables and relationships to manage authors, books, members, loans, and staff.

-- Create Authors table to store author details
CREATE TABLE Authors (
    AuthorID INT PRIMARY KEY AUTO_INCREMENT,
    FirstName VARCHAR(50) NOT NULL,
    LastName VARCHAR(50) NOT NULL
);

-- Create Books table to store book information
-- Each book is linked to one author via AuthorID (foreign key)
CREATE TABLE Books (
    BookID INT PRIMARY KEY AUTO_INCREMENT,
    Title VARCHAR(100) NOT NULL,
    AuthorID INT NOT NULL,
    ISBN VARCHAR(20) UNIQUE NOT NULL,
    PublishedYear YEAR,
    CONSTRAINT FK_Books_Authors FOREIGN KEY (AuthorID)
        REFERENCES Authors(AuthorID)
        ON DELETE CASCADE
);

-- Create Members table to store library member details
CREATE TABLE Members (
    MemberID INT PRIMARY KEY AUTO_INCREMENT,
    FirstName VARCHAR(50) NOT NULL,
    LastName VARCHAR(50) NOT NULL,
    Email VARCHAR(100) UNIQUE NOT NULL,
    Phone VARCHAR(20)
);

-- Create Loans table to track book loans to members
-- Each loan references a book and a member by foreign keys
CREATE TABLE Loans (
    LoanID INT PRIMARY KEY AUTO_INCREMENT,
    BookID INT NOT NULL,
    MemberID INT NOT NULL,
    LoanDate DATE NOT NULL,
    ReturnDate DATE,
    CONSTRAINT FK_Loans_Books FOREIGN KEY (BookID)
        REFERENCES Books(BookID),
    CONSTRAINT FK_Loans_Members FOREIGN KEY (MemberID)
        REFERENCES Members(MemberID)
);

-- Create Staff table to store library staff information
CREATE TABLE Staff (
    StaffID INT PRIMARY KEY AUTO_INCREMENT,
    FirstName VARCHAR(50) NOT NULL,
    LastName VARCHAR(50) NOT NULL,
    Position VARCHAR(50),
    Email VARCHAR(100) UNIQUE
);

-- Optional sample data insertion (uncomment to use)
-- INSERT INTO Authors (FirstName, LastName) VALUES ('Jane', 'Austen');
-- INSERT INTO Books (Title, AuthorID, ISBN, PublishedYear) VALUES ('Pride and Prejudice', 1, '978-0141199078', 1813);
-- INSERT INTO Members (FirstName, LastName, Email) VALUES ('John', 'Doe', 'john.doe@example.com');
-- INSERT INTO Loans (BookID, MemberID, LoanDate) VALUES (1, 1, CURDATE());
