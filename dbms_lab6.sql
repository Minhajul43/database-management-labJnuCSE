-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Dec 03, 2026 at 07:48 PM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.0.30

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `dbms_lab6`
--

-- --------------------------------------------------------

--
-- Table structure for table `course_lab6`
--

CREATE TABLE `course_lab6` (
  `CourseID` varchar(10) NOT NULL,
  `CourseTitle` varchar(70) NOT NULL,
  `DeptID` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `course_lab6`
--

INSERT INTO `course_lab6` (`CourseID`, `CourseTitle`, `DeptID`) VALUES
('B301', 'Accounting', 30),
('C101', 'Database Systems', 10),
('C102', 'Networks', 10),
('E201', 'Circuits', 20);

-- --------------------------------------------------------

--
-- Table structure for table `department_lab6`
--

CREATE TABLE `department_lab6` (
  `DeptID` int(11) NOT NULL,
  `DeptName` varchar(40) NOT NULL,
  `Building` varchar(40) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `department_lab6`
--

INSERT INTO `department_lab6` (`DeptID`, `DeptName`, `Building`) VALUES
(10, 'CSE', 'Science'),
(20, 'EEE', 'Engineering'),
(30, 'BBA', 'Business'),
(40, 'MAT', 'Academic');

-- --------------------------------------------------------

--
-- Table structure for table `enrollment_lab6`
--

CREATE TABLE `enrollment_lab6` (
  `StudentID` int(11) NOT NULL,
  `CourseID` varchar(10) NOT NULL,
  `Grade` varchar(3) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `enrollment_lab6`
--

INSERT INTO `enrollment_lab6` (`StudentID`, `CourseID`, `Grade`) VALUES
(101, 'C101', 'A'),
(101, 'C102', 'A-'),
(102, 'C101', 'B+'),
(103, 'E201', 'A');

-- --------------------------------------------------------

--
-- Table structure for table `student_lab6`
--

CREATE TABLE `student_lab6` (
  `StudentID` int(11) NOT NULL,
  `StudentName` varchar(60) NOT NULL,
  `DeptID` int(11) DEFAULT NULL,
  `CGPA` decimal(3,2) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `student_lab6`
--

INSERT INTO `student_lab6` (`StudentID`, `StudentName`, `DeptID`, `CGPA`) VALUES
(101, 'Amina', 10, 3.75),
(102, 'Rahim', 10, 3.42),
(103, 'Nusrat', 20, 3.81),
(104, 'Sadia', 30, 3.65),
(105, 'Farhan', NULL, 3.10);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `course_lab6`
--
ALTER TABLE `course_lab6`
  ADD PRIMARY KEY (`CourseID`),
  ADD KEY `fk_lab6_course_dept` (`DeptID`);

--
-- Indexes for table `department_lab6`
--
ALTER TABLE `department_lab6`
  ADD PRIMARY KEY (`DeptID`),
  ADD UNIQUE KEY `DeptName` (`DeptName`);

--
-- Indexes for table `enrollment_lab6`
--
ALTER TABLE `enrollment_lab6`
  ADD PRIMARY KEY (`StudentID`,`CourseID`),
  ADD KEY `CourseID` (`CourseID`);

--
-- Indexes for table `student_lab6`
--
ALTER TABLE `student_lab6`
  ADD PRIMARY KEY (`StudentID`),
  ADD KEY `fk_lab6_student_dept` (`DeptID`);

--
-- Constraints for dumped tables
--

--
-- Constraints for table `course_lab6`
--
ALTER TABLE `course_lab6`
  ADD CONSTRAINT `fk_lab6_course_dept` FOREIGN KEY (`DeptID`) REFERENCES `department_lab6` (`DeptID`);

--
-- Constraints for table `enrollment_lab6`
--
ALTER TABLE `enrollment_lab6`
  ADD CONSTRAINT `enrollment_lab6_ibfk_1` FOREIGN KEY (`StudentID`) REFERENCES `student_lab6` (`StudentID`),
  ADD CONSTRAINT `enrollment_lab6_ibfk_2` FOREIGN KEY (`CourseID`) REFERENCES `course_lab6` (`CourseID`);

--
-- Constraints for table `student_lab6`
--
ALTER TABLE `student_lab6`
  ADD CONSTRAINT `fk_lab6_student_dept` FOREIGN KEY (`DeptID`) REFERENCES `department_lab6` (`DeptID`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
