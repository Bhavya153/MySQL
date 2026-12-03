CREATE DATABASE FinalProject;
USE FinalProject;
SHOW DATABASES;

-- ------------------

CREATE TABLE Students (
    StudentID INT  AUTO_INCREMENT PRIMARY KEY,
    FirstName VARCHAR(50),
    LastName VARCHAR(50),
    Email VARCHAR(100),
    BirthDate DATE,
    EnrollmentDate DATE
);

INSERT INTO Students
(FirstName, LastName, Email, BirthDate, EnrollmentDate)
VALUES
('John', 'Doe', 'john.doe@email.com', '2000-01-15', '2022-08-01'),
('Jane', 'Smith', 'jane.smith@email.com', '1999-05-25', '2021-08-01'),
('Thea', 'Dore', 'thea@email.com', '2004-03-11', '2021-08-01');

SELECT * FROM Students;

UPDATE Students
SET LastName = 'Adore'
WHERE StudentID = 3;

DELETE FROM Students
WHERE StudentID = 4;

-- -------------------------

CREATE TABLE Departments (
    DepartmentID INT AUTO_INCREMENT PRIMARY KEY ,
    DepartmentName VARCHAR(100)
);

INSERT INTO Departments (DepartmentName)
VALUES
('Computer Science'),
('Mathematics');

SELECT * FROM Departments;

UPDATE Departments
SET DepartmentName = 'Applied Mathematics'
WHERE DepartmentID = 2;

DELETE FROM Departments
WHERE DepartmentID = 3;

-- ------------------------------

CREATE TABLE Courses (
    CourseID INT AUTO_INCREMENT PRIMARY KEY ,
    CourseName VARCHAR(100),
    DepartmentID INT,
    Credits INT,
    FOREIGN KEY (DepartmentID) REFERENCES Departments(DepartmentID)
);

INSERT INTO Courses (CourseName, DepartmentID, Credits)
VALUES
('Introduction to SQL', 1, 3),
('Data Structures', 2, 4);

SELECT * FROM Courses;

UPDATE Courses
SET Credits = 5
WHERE CourseID = 2;

DELETE FROM Courses
WHERE CourseID = 3;

-- ---------------------------------

CREATE TABLE Instructors (
    InstructorID INT  AUTO_INCREMENT PRIMARY KEY,
    FirstName VARCHAR(50),
    LastName VARCHAR(50),
    Email VARCHAR(100),
    DepartmentID INT,
    Salary DECIMAL(10,2),
    FOREIGN KEY (DepartmentID)
    REFERENCES Departments(DepartmentID)
);

INSERT INTO Instructors
(FirstName, LastName, Email, DepartmentID, Salary)
VALUES
('David', 'Joan', 'johnson@gmail.com', 1, 50000),
('Bob', 'Sentry', 'bob@gmail.com', 2, 45000);

SELECT * FROM Instructors;

UPDATE Instructors
SET Salary = 65000
WHERE InstructorID = 1;

DELETE FROM Instructors
WHERE InstructorID = 3;

-- --------------------------------------

CREATE TABLE Enrollments (
    EnrollmentID INT AUTO_INCREMENT PRIMARY KEY,
    StudentID INT,
    CourseID INT,
    EnrollmentDate DATE,
    FOREIGN KEY (StudentID) REFERENCES Students(StudentID),
    FOREIGN KEY (CourseID) REFERENCES Courses(CourseID)
);

INSERT INTO Enrollments (StudentID, CourseID, EnrollmentDate)
VALUES
(1, 1, '2022-08-01'),
(2, 2, '2021-08-01');

SELECT * FROM Enrollments;

UPDATE Enrollments
SET EnrollmentDate = '2023-09-01'
WHERE EnrollmentID = 1;

DELETE FROM Enrollments
WHERE EnrollmentID = 3;


-- --------------------------------------------

-- Queries to perfomr--------

SELECT * FROM Students
WHERE YEAR(EnrollmentDate) > 2022;

SELECT * FROM Courses
INNER JOIN Departments ON Courses.DepartmentID = Departments.DepartmentID
WHERE Departments.DepartmentName = 'Mathematics'
LIMIT 5;

SELECT
    cs.CourseName,
    COUNT(en.StudentID) AS TotalStudents
FROM Courses cs INNER JOIN Enrollments en ON cs.CourseID = en.CourseID
GROUP BY cs.CourseID, cs.CourseName
HAVING COUNT(en.StudentID) > 5;

SELECT
    st.StudentID,
    st.FirstName,
    st.LastName
FROM Students st 
INNER JOIN Enrollments en ON st.StudentID = en.StudentID
INNER JOIN Courses cs ON en.CourseID = cs.CourseID
WHERE cs.CourseName IN (
    'Introduction to SQL',
    'Data Structures'
)
GROUP BY st.StudentID, st.FirstName,  st.LastName
HAVING COUNT(DISTINCT cs.CourseID) = 2;

SELECT AVG(Credits) AS AverageCredits
FROM Courses;

SELECT MAX(ins.Salary) AS MaximumSalary
FROM Instructors ins
INNER JOIN Departments dp ON ins.DepartmentID = dp.DepartmentID
WHERE dp.DepartmentName = 'Computer Science';

SELECT
    dp.DepartmentName,
    COUNT(DISTINCT en.StudentID) AS TotalStudents
FROM Departments dp
LEFT JOIN Courses cs ON dp.DepartmentID = cs.DepartmentID
LEFT JOIN Enrollments en ON cs.CourseID = en.CourseID
GROUP BY dp.DepartmentID, dp.DepartmentName;

SELECT st.StudentID, st.FirstName,st.LastName, cs.CourseName
FROM Students st
INNER JOIN Enrollments en ON st.StudentID = en.StudentID
INNER JOIN Courses cs ON en.CourseID = cs.CourseID;

SELECT  st.StudentID, st.FirstName, st.LastName, cs.CourseName
FROM Students st
LEFT JOIN Enrollments en ON st.StudentID = en.StudentID
LEFT JOIN Courses cs ON en.CourseID = cs.CourseID;

SELECT * FROM Students
WHERE StudentID IN (
    SELECT StudentID FROM Enrollments
    WHERE CourseID IN (
        SELECT CourseID
        FROM Enrollments
        GROUP BY CourseID
        HAVING COUNT(StudentID) > 10
    )
);

SELECT StudentID, FirstName,  LastName, EnrollmentDate,
    YEAR(EnrollmentDate) AS EnrollmentYear
FROM Students;

SELECT InstructorID,
    CONCAT(FirstName, ' ', LastName) AS FullName
FROM Instructors;

SELECT EnrollmentID, StudentID,  CourseID,  EnrollmentDate,
    COUNT(*) OVER (
        ORDER BY EnrollmentDate, EnrollmentID
    ) AS RunningTotal
FROM Enrollments;

SELECT StudentID,  FirstName, LastName,  EnrollmentDate,
    CASE
        WHEN TIMESTAMPDIFF(YEAR, EnrollmentDate, CURDATE()) > 4
        THEN 'Senior'
        ELSE 'Junior'
    END AS StudentStatus
FROM Students;












