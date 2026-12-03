-- ============================================
-- STUDENT DATABASE
-- ============================================

-- Create Database
CREATE DATABASE  Student;

-- Select Database
USE Student;


-- ============================================
-- STUDENT TABLE
-- ============================================

CREATE TABLE Student (
    StudentID INT PRIMARY KEY AUTO_INCREMENT,
    Name VARCHAR(100) NOT NULL,
    Email VARCHAR(100) UNIQUE,
    Age INT,
    Gender VARCHAR(10),
    Department VARCHAR(50),
    Semester INT,
    CGPA DECIMAL(3,2)
);


-- ============================================
-- INSERT STUDENTS
-- ============================================

INSERT INTO Student
(Name, Email, Age, Gender, Department, Semester, CGPA)
VALUES
('Minhajul Islam', 'minhajul@gmail.com', 21, 'Male', 'CSE', 3, 3.72),
('Juel Rana', 'juel@gmail.com', 22, 'Male', 'CSE', 3, 3.50),
('Tahmeed Islam', 'tahmeed@gmail.com', 21, 'Male', 'CSE', 3, 3.65),
('Neha Khan', 'neha@gmail.com', 21, 'Female', 'CSE', 3, 3.80),
('Liza Akter', 'liza@gmail.com', 22, 'Female', 'CSE', 3, 3.90);INSERT INTO Student
(Name, Email, Age, Gender, Department, Semester, CGPA)
VALUES
('Minhajul Islam', 'minhajul@gmail.com', 21, 'Male', 'CSE', 3, 3.72),
('Juel Rana', 'juel@gmail.com', 22, 'Male', 'CSE', 3, 3.50),
('Tahmeed Islam', 'tahmeed@gmail.com', 21, 'Male', 'CSE', 3, 3.65),
('Neha Khan', 'neha@gmail.com', 21, 'Female', 'CSE', 3, 3.80),
('Liza Akter', 'liza@gmail.com', 22, 'Female', 'CSE', 3, 3.90);


-- ============================================
-- VIEW ALL STUDENTS
-- ============================================

SELECT * FROM Student;