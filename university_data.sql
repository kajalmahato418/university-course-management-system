-- ========================================================================
-- FINAL PROJECT - UNIVERSITY COURSE MANAGEMENT SYSTEM
-- DATABASE - UniversityDB
-- ========================================================================

DROP DATABASE IF EXISTS UniversityDB;
CREATE DATABASE UniversityDB;
USE UniversityDB;

CREATE TABLE Departments (
    DepartmentID   INT PRIMARY KEY AUTO_INCREMENT,
    DepartmentName VARCHAR(50) NOT NULL UNIQUE
);

CREATE TABLE Students (
    StudentID      INT PRIMARY KEY AUTO_INCREMENT,
    FirstName      VARCHAR(30)  NOT NULL,
    LastName       VARCHAR(30)  NOT NULL,
    Email          VARCHAR(100) NOT NULL UNIQUE,
    BirthDate      DATE         NOT NULL,
    EnrollmentDate DATE         NOT NULL
);

CREATE TABLE Courses (
    CourseID     INT PRIMARY KEY AUTO_INCREMENT,
    CourseName   VARCHAR(100) NOT NULL,
    DepartmentID INT NOT NULL,
    Credits      INT NOT NULL CHECK (Credits > 0),
    FOREIGN KEY (DepartmentID) REFERENCES Departments(DepartmentID)
);

CREATE TABLE Instructors (
    InstructorID INT PRIMARY KEY AUTO_INCREMENT,
    FirstName    VARCHAR(30)  NOT NULL,
    LastName     VARCHAR(30)  NOT NULL,
    Email        VARCHAR(100) NOT NULL UNIQUE,
    DepartmentID INT NOT NULL,
    Salary       DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (DepartmentID) REFERENCES Departments(DepartmentID)
);

CREATE TABLE Enrollments (
    EnrollmentID   INT PRIMARY KEY AUTO_INCREMENT,
    StudentID      INT  NOT NULL,
    CourseID       INT  NOT NULL,
    EnrollmentDate DATE NOT NULL,
    FOREIGN KEY (StudentID) REFERENCES Students(StudentID),
    FOREIGN KEY (CourseID)  REFERENCES Courses(CourseID)
);

INSERT INTO Departments (DepartmentID, DepartmentName) VALUES
(1, 'Computer Science'),
(2, 'Mathematics');

INSERT INTO Students (StudentID, FirstName, LastName, Email, BirthDate, EnrollmentDate) VALUES
(1,  'John',   'Doe',    'john.doe@email.com',     '2000-01-15', '2022-08-01'),
(2,  'Jane',   'Smith',  'jane.smith@email.com',   '1999-05-25', '2021-08-01'),
(3,  'Amit',   'Patel',  'amit.patel@email.com',   '2001-03-10', '2023-08-01'),
(4,  'Priya',  'Sharma', 'priya.sharma@email.com', '2000-07-21', '2023-08-01'),
(5,  'Rahul',  'Verma',  'rahul.verma@email.com',  '2002-11-02', '2024-08-01'),
(6,  'Sneha',  'Mehta',  'sneha.mehta@email.com',  '2001-09-14', '2024-08-01'),
(7,  'Karan',  'Singh',  'karan.singh@email.com',  '1999-12-30', '2020-08-01'),
(8,  'Neha',   'Gupta',  'neha.gupta@email.com',   '2000-04-18', '2020-08-01'),
(9,  'Vikram', 'Rao',    'vikram.rao@email.com',   '2002-02-05', '2025-08-01'),
(10, 'Anita',  'Desai',  'anita.desai@email.com',  '2003-06-27', '2025-08-01'),
(11, 'Rohan',  'Joshi',  'rohan.joshi@email.com',  '2001-01-09', '2023-08-01'),
(12, 'Pooja',  'Nair',   'pooja.nair@email.com',   '2002-08-23', '2024-08-01'),
(13, 'Manish', 'Kumar',  'manish.kumar@email.com', '2000-10-11', '2022-08-01'),
(14, 'Kiran',  'Shah',   'kiran.shah@email.com',   '2003-03-03', '2025-08-01');

INSERT INTO Courses (CourseID, CourseName, DepartmentID, Credits) VALUES
(101, 'Introduction to SQL', 1, 3),
(102, 'Data Structures',     2, 4),
(103, 'Calculus',            2, 4),
(104, 'Linear Algebra',      2, 3),
(105, 'Database Design',     1, 3);

INSERT INTO Instructors (InstructorID, FirstName, LastName, Email, DepartmentID, Salary) VALUES
(1, 'Alice', 'Johnson', 'alice.johnson@univ.com', 1, 85000.00),
(2, 'Bob',   'Lee',     'bob.lee@univ.com',       2, 78000.00),
(3, 'Carol', 'White',   'carol.white@univ.com',   1, 92000.00),
(4, 'David', 'Brown',   'david.brown@univ.com',   2, 81000.00);

INSERT INTO Enrollments (EnrollmentID, StudentID, CourseID, EnrollmentDate) VALUES
(1,  1,  101, '2022-08-01'),
(2,  2,  102, '2021-08-01'),
(3,  3,  101, '2023-08-05'),
(4,  4,  101, '2023-08-05'),
(5,  5,  101, '2024-08-05'),
(6,  6,  101, '2024-08-05'),
(7,  7,  101, '2020-08-05'),
(8,  8,  101, '2020-08-05'),
(9,  9,  101, '2025-08-05'),
(10, 10, 101, '2025-08-05'),
(11, 11, 101, '2023-08-06'),
(12, 12, 101, '2024-08-06'),
(13, 13, 101, '2022-08-06'),
(14, 1,  102, '2022-08-10'),
(15, 3,  102, '2023-08-10'),
(16, 4,  103, '2023-08-11'),
(17, 5,  104, '2024-08-11'),
(18, 7,  105, '2020-08-12');

-- Q1. CRUD
INSERT INTO Departments (DepartmentID, DepartmentName) VALUES (3, 'Physics');
INSERT INTO Students (StudentID, FirstName, LastName, Email, BirthDate, EnrollmentDate)
VALUES (99, 'Test', 'Student', 'test.student@email.com', '2001-01-01', '2024-01-15');
INSERT INTO Courses (CourseID, CourseName, DepartmentID, Credits)
VALUES (999, 'Quantum Physics', 3, 5);
INSERT INTO Instructors (InstructorID, FirstName, LastName, Email, DepartmentID, Salary)
VALUES (99, 'Eva', 'Green', 'eva.green@univ.com', 3, 70000.00);
INSERT INTO Enrollments (EnrollmentID, StudentID, CourseID, EnrollmentDate)
VALUES (99, 99, 999, '2024-01-20');

SELECT * FROM Departments;
SELECT * FROM Students;
SELECT * FROM Courses;
SELECT * FROM Instructors;
SELECT * FROM Enrollments;

UPDATE Departments SET DepartmentName = 'Applied Physics' WHERE DepartmentID = 3;
UPDATE Students    SET Email = 'test.updated@email.com'   WHERE StudentID = 99;
UPDATE Courses     SET Credits = 6                        WHERE CourseID = 999;
UPDATE Instructors SET Salary = 75000.00                  WHERE InstructorID = 99;
UPDATE Enrollments SET EnrollmentDate = '2024-02-01'      WHERE EnrollmentID = 99;

DELETE FROM Enrollments WHERE EnrollmentID = 99;
DELETE FROM Instructors WHERE InstructorID = 99;
DELETE FROM Courses     WHERE CourseID = 999;
DELETE FROM Students    WHERE StudentID = 99;
DELETE FROM Departments WHERE DepartmentID = 3;

-- Q2. Retrieve students who enrolled after 2022
SELECT * FROM Students WHERE YEAR(EnrollmentDate) > 2022;

-- Q3. Courses offered by the Mathematics department (limit 5)
SELECT c.CourseID, c.CourseName, c.Credits
FROM Courses c
JOIN Departments d ON c.DepartmentID = d.DepartmentID
WHERE d.DepartmentName = 'Mathematics'
LIMIT 5;

-- Q4. Number of students in each course, only courses with > 5 students
SELECT c.CourseID, c.CourseName, COUNT(e.StudentID) AS TotalStudents
FROM Courses c
JOIN Enrollments e ON c.CourseID = e.CourseID
GROUP BY c.CourseID, c.CourseName
HAVING COUNT(e.StudentID) > 5;

-- Q5. Students enrolled in BOTH Introduction to SQL AND Data Structures
SELECT s.StudentID, s.FirstName, s.LastName
FROM Students s
JOIN Enrollments e ON s.StudentID = e.StudentID
JOIN Courses c     ON e.CourseID  = c.CourseID
WHERE c.CourseName IN ('Introduction to SQL', 'Data Structures')
GROUP BY s.StudentID, s.FirstName, s.LastName
HAVING COUNT(DISTINCT c.CourseName) = 2;

-- Q6. Students enrolled in EITHER Introduction to SQL OR Data Structures
SELECT DISTINCT s.StudentID, s.FirstName, s.LastName
FROM Students s
JOIN Enrollments e ON s.StudentID = e.StudentID
JOIN Courses c     ON e.CourseID  = c.CourseID
WHERE c.CourseName IN ('Introduction to SQL', 'Data Structures');

-- Q7. Average number of credits for all courses
SELECT AVG(Credits) AS AverageCredits FROM Courses;

-- Q8. Maximum salary of instructors in the Computer Science department
SELECT MAX(i.Salary) AS MaxSalary
FROM Instructors i
JOIN Departments d ON i.DepartmentID = d.DepartmentID
WHERE d.DepartmentName = 'Computer Science';

-- Q9. Number of students enrolled in each department
SELECT d.DepartmentID, d.DepartmentName,
       COUNT(DISTINCT e.StudentID) AS TotalStudents
FROM Departments d
LEFT JOIN Courses c     ON d.DepartmentID = c.DepartmentID
LEFT JOIN Enrollments e ON c.CourseID     = e.CourseID
GROUP BY d.DepartmentID, d.DepartmentName;

-- Q10. INNER JOIN: students and their corresponding courses
SELECT s.StudentID, s.FirstName, s.LastName, c.CourseName
FROM Students s
INNER JOIN Enrollments e ON s.StudentID = e.StudentID
INNER JOIN Courses c     ON e.CourseID  = c.CourseID
ORDER BY s.StudentID;

-- Q11. LEFT JOIN: all students and their courses, if any
SELECT s.StudentID, s.FirstName, s.LastName, c.CourseName
FROM Students s
LEFT JOIN Enrollments e ON s.StudentID = e.StudentID
LEFT JOIN Courses c     ON e.CourseID  = c.CourseID
ORDER BY s.StudentID;

-- Q12. Subquery: students enrolled in courses that have > 10 students
SELECT DISTINCT s.StudentID, s.FirstName, s.LastName
FROM Students s
JOIN Enrollments e ON s.StudentID = e.StudentID
WHERE e.CourseID IN (
    SELECT CourseID
    FROM Enrollments
    GROUP BY CourseID
    HAVING COUNT(StudentID) > 10
);

-- Q13. Extract the year from the EnrollmentDate of students
SELECT StudentID, FirstName, LastName,
       EnrollmentDate,
       YEAR(EnrollmentDate) AS EnrollmentYear
FROM Students;

-- Q14. Concatenate the instructor's first and last name
SELECT InstructorID,
       CONCAT(FirstName, ' ', LastName) AS InstructorFullName
FROM Instructors;

-- Q15. Running total of students enrolled in courses (window function)
SELECT CourseID,
       COUNT(StudentID) AS StudentsInCourse,
       SUM(COUNT(StudentID)) OVER (ORDER BY CourseID) AS RunningTotal
FROM Enrollments
GROUP BY CourseID
ORDER BY CourseID;

-- Q16. Label students 'Senior' or 'Junior' using CASE
SELECT StudentID, FirstName, LastName, EnrollmentDate,
       CASE
           WHEN EnrollmentDate < DATE_SUB(CURDATE(), INTERVAL 4 YEAR) THEN 'Senior'
           ELSE 'Junior'
       END AS StudentLevel
FROM Students;