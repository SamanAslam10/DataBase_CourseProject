CREATE DATABASE Lab2Task;
GO
USE Lab2Task;
GO
CREATE TABLE studentTable(
RegistrationNumber varchar(100),
Name varchar(100),
Department varchar(100),
Session INT PRIMARY KEY,
CGPA Decimal(10,2),
Address varchar(100)
);
GO
INSERT INTO studentTable(RegistrationNumber,Name,Department,Session,CGPA,Address)
VALUES
('78','Saman','CS',2024,4,'Lahore'),
('79','Amina','PharmD',2000,3.9,'Lahore');
GO
SELECT * FROM studentTable
GO
DELETE FROM studentTable 
WHERE RegistrationNumber = 'hii'
GO
UPDATE studentTable
SET Session = 2023 
WHERE RegistrationNumber = 79;
GO
SELECT RegistrationNumber , Name
FROM studentTable;