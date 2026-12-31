IF DB_ID(N'StudentMarksLab') IS NULL
    EXEC(N'CREATE DATABASE StudentMarksLab');
GO

USE StudentMarksLab;
GO

IF DB_NAME() <> N'StudentMarksLab'
    THROW 50000, 'Select StudentMarksLab before continuing.', 1;

IF OBJECT_ID(N'dbo.Students') IS NOT NULL OR OBJECT_ID(N'dbo.Courses') IS NOT NULL
    THROW 50001, 'Tables already exist. No data was changed.', 1;

SET XACT_ABORT ON;
BEGIN TRANSACTION;

CREATE TABLE dbo.Courses (
    CourseId INT PRIMARY KEY,
    CourseName VARCHAR(30) NOT NULL
);

CREATE TABLE dbo.Students (
    StudentId INT NOT NULL,
    StudentName VARCHAR(30) NOT NULL,
    CourseId INT NOT NULL REFERENCES dbo.Courses(CourseId),
    Marks INT NOT NULL CHECK (Marks BETWEEN 0 AND 100)
);

INSERT INTO dbo.Courses (CourseId, CourseName)
VALUES (1, 'SQL'), (2, 'Python'), (3, 'Java'), (4, 'Angular');

INSERT INTO dbo.Students (StudentId, StudentName, CourseId, Marks)
VALUES
(1, 'Asha',  1, 95),
(2, 'Bilal', 1, 90),
(3, 'Diya',  1, 90),
(4, 'Kabir', 1, 80),
(5, 'Meera', 1, 80),
(6, 'Ravi',  1, 75),
(7, 'Sara',  2, 95),
(8, 'Arun',  2, 85),
(9, 'Zoya',  2, 85),
(10,'John',  2, 65),
(11,'Isha',  3, 88),
(12,'Omar',  3, 68);

COMMIT TRANSACTION;

SELECT * FROM dbo.Courses ORDER BY CourseId;

SELECT * FROM dbo.Students ORDER BY StudentId;

SELECT * FROM Students
ORDER BY Marks DESC;

SELECT StudentName, Marks
FROM Students
WHERE Marks >= 85;

SELECT S.StudentName, C.CourseName, S.Marks
FROM Students S
INNER JOIN Courses C ON S.CourseId = C.CourseId;

SELECT S.StudentName, C.CourseName, S.Marks
FROM Students S
JOIN Courses C ON S.CourseId = C.CourseId;

SELECT S.StudentName, C.CourseName
FROM Students S
JOIN Courses C ON S.CourseId = C.CourseId
WHERE C.CourseName = 'Python';

SELECT S.StudentName, C.CourseName, S.Marks
FROM Students S
JOIN Courses C ON S.CourseId = C.CourseId
WHERE S.Marks >= 90;

SELECT C.CourseName, S.StudentName
FROM Courses C
LEFT JOIN Students S ON C.CourseId = S.CourseId;

SELECT C.CourseName
FROM Courses C
LEFT JOIN Students S ON C.CourseId = S.CourseId
WHERE S.StudentId IS NULL;

SELECT C.CourseName, COUNT(S.StudentId) AS TotalStudents
FROM Courses C
LEFT JOIN Students S ON C.CourseId = S.CourseId
GROUP BY C.CourseName;

SELECT StudentName, Marks
FROM Students
WHERE Marks = (SELECT MAX(Marks) FROM Students);

SELECT StudentName, Marks
FROM Students
WHERE Marks = (SELECT MIN(Marks) FROM Students);

SELECT StudentName, Marks
FROM Students
WHERE Marks > (SELECT AVG(Marks) FROM Students);

SELECT StudentName, Marks
FROM Students
WHERE CourseId = (
    SELECT CourseId FROM Courses
    WHERE CourseName = 'Java'
);

SELECT MAX(Marks) AS SecondHighest
FROM Students
WHERE Marks < (SELECT MAX(Marks) FROM Students);

SELECT StudentName, Marks,
       ROW_NUMBER() OVER (ORDER BY Marks DESC, StudentId) AS RowNum
FROM dbo.Students
WHERE CourseId = 1
ORDER BY Marks DESC, StudentId;

SELECT StudentName, Marks,
       ROW_NUMBER() OVER (ORDER BY Marks DESC, StudentId) AS RowNum,
       RANK() OVER (ORDER BY Marks DESC) AS RankNum
FROM Students
WHERE CourseId = 1
ORDER BY Marks DESC, StudentId;

SELECT StudentName, Marks,
       ROW_NUMBER() OVER (ORDER BY Marks DESC, StudentId) AS RowNum,
       RANK() OVER (ORDER BY Marks DESC) AS RankNum,
       DENSE_RANK() OVER (ORDER BY Marks DESC) AS DenseRankNum
FROM Students
WHERE CourseId = 1
ORDER BY Marks DESC, StudentId;

SELECT StudentName, Marks,
       RANK() OVER (ORDER BY Marks DESC) AS RankNum
FROM Students
WHERE CourseId = 2
ORDER BY Marks DESC, StudentId;

CREATE UNIQUE CLUSTERED INDEX IX_StudentId
ON dbo.Students(StudentId);
GO

SELECT * FROM dbo.Students WITH (FORCESCAN)
WHERE StudentId = 4;

SELECT * FROM dbo.Students WITH (FORCESEEK)
WHERE StudentId = 4;
