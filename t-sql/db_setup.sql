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
    AcademicTitle NVARCHAR(15) NOT NULL,
    FirstName NVARCHAR(55) NOT NULL,
    LastName NVARCHAR(55) NOT NULL,
    Email NVARCHAR(200) NOT NULL,
    DepartmentId INT NOT NULL FOREIGN KEY REFERENCES Departments(Id),
    Room NVARCHAR(10) NOT NULL,
    BirthDate DATE NOT NULL DEFAULT '1980-01-01'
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

USE AppDB;
GO

INSERT INTO Professors (AcademicTitle, FirstName, LastName, Email, DepartmentId, Room, BirthDate) VALUES
(N'dr hab.', N'Jan', N'Kowalski', N'jan.kowalski@uken.krakow.pl', 2, N'401N', '1976-04-12'),
(N'dr', N'Anna', N'Nowak', N'anna.nowak@uken.krakow.pl', 1, N'402N', '1984-09-23'),
(N'dr inż.', N'Piotr', N'Nowak', N'piotr.nowak@uken.krakow.pl', 3, N'403N', '1981-02-17'),
(N'dr', N'Jakub', N'Wójcik', N'jakub.wojcik@uken.krakow.pl', 5, N'404N', '1987-11-05'),
(N'dr hab.', N'Małgorzata', N'Kaczmarczyk', N'malgorzata.kaczmarczyk@uken.krakow.pl', 4, N'405N', '1974-06-30'),
(N'mgr', N'Jan', N'Lis', N'jan.lis@uken.krakow.pl', 2, N'406N', '1992-01-19'),
(N'dr inż.', N'Tomasz', N'Wiśniewski', N'tomasz.wisniewski@uken.krakow.pl', 1, N'407N', '1979-08-14'),
(N'dr', N'Katarzyna', N'Kowalczyk', N'katarzyna.kowalczyk@uken.krakow.pl', 3, N'408N', '1985-03-27'),
(N'prof. dr hab.', N'Michał', N'Kamiński', N'michal.kaminski@uken.krakow.pl', 4, N'409N', '1969-12-03'),
(N'dr', N'Agnieszka', N'Lewandowska', N'agnieszka.lewandowska@uken.krakow.pl', 5, N'410N', '1986-07-11'),
(N'dr inż.', N'Paweł', N'Zieliński', N'pawel.zielinski@uken.krakow.pl', 1, N'411N', '1982-10-22'),
(N'dr', N'Magdalena', N'Szymańska', N'magdalena.szymanska@uken.krakow.pl', 2, N'412N', '1988-05-09'),
(N'dr', N'Marcin', N'Woźniak', N'marcin.wozniak@uken.krakow.pl', 3, N'413N', '1983-09-02'),
(N'dr hab.', N'Ewa', N'Dąbrowska', N'ewa.dabrowska@uken.krakow.pl', 4, N'415N', '1975-11-28'),
(N'dr inż.', N'Łukasz', N'Kozłowski', N'lukasz.kozlowski@uken.krakow.pl', 5, N'417N', '1980-04-16'),
(N'mgr', N'Karolina', N'Mazur', N'karolina.mazur@uken.krakow.pl', 2, N'420N', '1993-03-08');
GO

SELECT * FROM Departments;
SELECT * FROM Courses;
SELECT * FROM Professors;
SELECT * FROM Reviews;
SELECT * FROM ReviewAudit;