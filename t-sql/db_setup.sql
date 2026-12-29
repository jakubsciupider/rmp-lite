CREATE DATABASE AppDB;
GO

USE AppDB;
GO

CREATE TABLE Departments (
    Id INT IDENTITY(1,1) PRIMARY KEY,
    Name NVARCHAR(100) NOT NULL
);
GO

CREATE TABLE Courses (
    Id INT IDENTITY(1,1) PRIMARY KEY,
    Title NVARCHAR(150) NOT NULL,
    DepartmentId INT NOT NULL FOREIGN KEY REFERENCES Departments(Id)
);
GO

CREATE TABLE Professors (
    Id INT IDENTITY(1,1) PRIMARY KEY,
    FirstName NVARCHAR(55) NOT NULL,
    LastName NVARCHAR(55) NOT NULL,
    DepartmentId INT NOT NULL FOREIGN KEY REFERENCES Departments(Id),
    AvgRating DECIMAL(4,2) NOT NULL DEFAULT 0.00
);
GO

CREATE TABLE Reviews (
    Id INT IDENTITY(1,1) PRIMARY KEY,
    ProfessorId INT NOT NULL FOREIGN KEY REFERENCES Professors(Id),
    CourseId INT NOT NULL FOREIGN KEY REFERENCES Courses(Id),
    Rating INT NOT NULL CHECK (Rating BETWEEN 1 AND 10),
    Difficulty INT NOT NULL CHECK (Difficulty BETWEEN 1 AND 10),
    Comment NVARCHAR(500),
    CreatedAt DATETIME NOT NULL DEFAULT GETDATE()
);
GO

CREATE TABLE ReviewAudit (
    Id INT IDENTITY(1,1) PRIMARY KEY,
    ReviewId INT NOT NULL,
    Operation NVARCHAR(20) NOT NULL,
    ChangedAt DATETIME NOT NULL DEFAULT GETDATE()
);
GO

INSERT INTO Departments (Name) VALUES
(N'Katedra Inżynierii Komputerowej'),
(N'Katedra Inżynierii Oprogramowania'),
(N'Katedra Cyberbezpieczeństwa'),
(N'Katedra Matematyki Stosowanej'),
(N'Katedra Data Science');
GO

INSERT INTO Courses (Title, DepartmentId) VALUES
(N'Programowanie systemowe', 1),
(N'Systemy operacyjne', 1),
(N'Bazy danych w aplikacjach internetowych', 2),
(N'Programownie w języku Python', 2),
(N'Kryptografia i bezpieczeństwo aplikacji', 3),
(N'Testy i analiza malware', 3),
(N'Algebra liniowa', 4),
(N'Matematyka dyskretna', 4),
(N'Uczenie maszynowe i sieci neuronowe', 5),
(N'Sieci komputerowe', 5);
GO

INSERT INTO Professors (FirstName, LastName, DepartmentId) VALUES
(N'Jan', N'Kowalski', 2),
(N'Anna', N'Nowak', 1),
(N'Piotr', N'Nowak', 3),
(N'Jakub', N'Wójcik', 5),
(N'Małgorzata', N'Kaczmarczyk', 4),
(N'Jan', N'Lis', 2),
(N'Tomasz', N'Wiśniewski', 1),
(N'Katarzyna', N'Kowalczyk', 3),
(N'Michał', N'Kamiński', 4),
(N'Agnieszka', N'Lewandowska', 5),
(N'Paweł', N'Zieliński', 1),
(N'Magdalena', N'Szymańska', 2),
(N'Marcin', N'Woźniak', 3),
(N'Ewa', N'Dąbrowska', 4),
(N'Łukasz', N'Kozłowski', 5),
(N'Karolina', N'Mazur', 2);
GO

SELECT * FROM Departments;
SELECT * FROM Courses;
SELECT * FROM Professors;
SELECT * FROM Reviews;
SELECT * FROM ReviewAudit;