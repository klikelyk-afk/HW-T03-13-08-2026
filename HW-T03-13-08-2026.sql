USE master;
GO

IF EXISTS (SELECT name FROM sys.databases WHERE name = N'Academy')
    DROP DATABASE Academy;
GO

CREATE DATABASE Academy;
GO

USE Academy;
GO

CREATE TABLE Groups (
    Id INT PRIMARY KEY IDENTITY(1,1) NOT NULL,
    Name NVARCHAR(10) NOT NULL UNIQUE CHECK (Name <> ''),
    Rating INT NOT NULL CHECK (Rating BETWEEN 0 AND 5),
    Year INT NOT NULL CHECK (Year BETWEEN 1 AND 5)
);

CREATE TABLE Departments (
    Id INT PRIMARY KEY IDENTITY(1,1) NOT NULL,
    Financing MONEY NOT NULL DEFAULT 0 CHECK (Financing >= 0),
    Name NVARCHAR(100) NOT NULL UNIQUE CHECK (Name <> '')
);

CREATE TABLE Faculties (
    Id INT PRIMARY KEY IDENTITY(1,1) NOT NULL,
    Dean NVARCHAR(MAX) NOT NULL CHECK (Dean <> ''),
    Name NVARCHAR(100) NOT NULL UNIQUE CHECK (Name <> '')
);

CREATE TABLE Teachers (
    Id INT PRIMARY KEY IDENTITY(1,1) NOT NULL,
    EmploymentDate DATE NOT NULL CHECK (EmploymentDate >= '1990-01-01'),
    IsAssistant BIT NOT NULL DEFAULT 0,
    IsProfessor BIT NOT NULL DEFAULT 0,
    Name NVARCHAR(MAX) NOT NULL CHECK (Name <> ''),
    Position NVARCHAR(MAX) NOT NULL CHECK (Position <> ''),
    Premium MONEY NOT NULL DEFAULT 0 CHECK (Premium >= 0),
    Salary MONEY NOT NULL CHECK (Salary > 0),
    Surname NVARCHAR(MAX) NOT NULL CHECK (Surname <> '')
);
GO

INSERT INTO Groups (Name, Rating, Year) VALUES 
(N'P11', 5, 2),
(N'F22', 3, 5),
(N'CS31', 4, 5);

INSERT INTO Departments (Financing, Name) VALUES 
(5000, N'Software Development'),
(30000, N'Design'),
(9000, N'Cybersecurity');

INSERT INTO Faculties (Dean, Name) VALUES 
(N'James Smith', N'Computer Science'),
(N'John Doe', N'Cybersecurity'),
(N'Anna White', N'Software Engineering');

INSERT INTO Teachers (EmploymentDate, IsAssistant, IsProfessor, Name, Position, Premium, Salary, Surname) VALUES 
('1995-03-15', 0, 1, N'Олександр', N'Професор', 1200, 2500, N'Шевченко'),
('2005-09-01', 1, 0, N'Олена', N'Асистент', 300, 500, N'Коваленко'),
('1998-11-20', 1, 0, N'Дмитро', N'Асистент', 200, 600, N'Бойко'),
('2010-04-12', 0, 0, N'Ірина', N'Викладач', 150, 1100, N'Ткаченко');
GO

SELECT * FROM Groups;
SELECT * FROM Departments;
SELECT * FROM Faculties;
SELECT * FROM Teachers;