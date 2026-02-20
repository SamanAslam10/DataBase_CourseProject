CREATE DATABASE UniversityDB;
USE UniversityDB;
GO 

CREATE TABLE Students 
(
	StudentID int Primary Key IDENTITY(1001 , 1),
	FirstName Varchar(50) Not Null,
	LastName Varchar(50) Not Null,
	Age int CHECK (Age >= 16),
	Major Varchar(50)
);
GO

ALTER TABLE Students
ADD Email Varchar(100) UNIQUE;
GO

CREATE TABLE Courses 
(
	CourseID int ,
	CourseName Varchar(100) NOT NULL,
	Instructor Varchar(50) NOT NULL,
	Credits int DEFAULT 3,
	Department Varchar(50),
	Primary key(CourseID)
);

GO

CREATE TABLE Enrollments
(
	EnrollmentID int Primary key Identity(1,1),
	StudentID int ,
	FOREIGN KEY (StudentID) REFERENCES Students(StudentID),
	CourseID int,
	FOREIGN KEY (CourseID) REFERENCES Courses(CourseID),
	EnrollmentDate Date
);

GO

CREATE INDEX idx_student_lastname ON Students (LastName);

GO 

ALTER TABLE Courses
DROP COLUMN Department;

GO

SELECT StudentID , FirstName , LastName , Age , Major
INTO SeniorStudents
FROM Students
WHERE Age >= 20;