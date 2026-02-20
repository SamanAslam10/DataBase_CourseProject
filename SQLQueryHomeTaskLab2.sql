CREATE DATABASE Lab2_Home
GO
CREATE TABLE Student(
RegistrationNumber varchar(100),
Name varchar(100),
Department varchar(100),
Session INT PRIMARY KEY,
CGPA Decimal(10,2),
Address varchar(100)
);
GO
CREATE TABLE Course(
Name varchar(100),
Code varchar(100)
);
GO
CREATE TABLE Enrollments(
RegistrationNumber varchar(100),
CourseName varchar(100)
);
GO
CREATE TABLE Attendance(
RegistrationNumber varchar(100),
CourseName varchar(100),
TimeStamp DATETIME ,
Status BIT
);
GO
INSERT INTO Student(RegistrationNumber,Name,Department,Session,Address)
VALUES
('10','Saman','CS','2025','Lahore'),
('12','Amina','PharmD','2024','Lahore'),
('11','Ali','CS','2023','Lahore');
GO
UPDATE Student
SET Department = 'Pharma'
WHERE RegistrationNumber = '12';
GO
SELECT * FROM Student 
GO
SELECT Name,Department FROM Student WHERE RegistrationNumber = '10';
GO
DELETE FROM Student
WHERE RegistrationNumber = '11';
GO
INSERT INTO Course(Name,Code)
VALUES 
('Saman','78'),
('Amina','34'),
('Sania','90');
GO
UPDATE Course
SET Code = '60'
WHERE Code = '90';
GO
SELECT * FROM Course
GO
SELECT Name From Course
WHERE Code = '34';
GO
DELETE FROM Course
WHERE Code = '60';