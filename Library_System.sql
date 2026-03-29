-- 1. Create Database
CREATE DATABASE LibraryDB;
USE LibraryDB;

-- 2. Create Tables with Relationships
CREATE TABLE Authors (
    AuthorID INT PRIMARY KEY,
    AuthorName VARCHAR(100)
);

CREATE TABLE Books (
    BookID INT PRIMARY KEY,
    Title VARCHAR(100),
    AuthorID INT,
    FOREIGN KEY (AuthorID) REFERENCES Authors(AuthorID)
);

-- 3. Insert Sample Data
INSERT INTO Authors VALUES (1, 'Robert Lafore'), (2, 'Herbert Schildt');
INSERT INTO Books VALUES (101, 'Object Oriented Programming in C++', 1), (102, 'Java The Complete Reference', 2);

-- 4. Professional Query (Join)
SELECT Books.Title, Authors.AuthorName 
FROM Books 
JOIN Authors ON Books.AuthorID = Authors.AuthorID;
