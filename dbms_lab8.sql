-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Dec 03, 2026 at 08:00 PM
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
-- Database: `dbms_lab8`
--

-- --------------------------------------------------------

--
-- Table structure for table `employee`
--

CREATE TABLE `employee` (
  `id` int(11) NOT NULL,
  `name` varchar(50) DEFAULT NULL,
  `salary` decimal(10,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `employee`
--

INSERT INTO `employee` (`id`, `name`, `salary`) VALUES
(1, 'Amina', 33000.00),
(2, 'Rahim', 40000.00),
(3, 'Nusrat', 50000.00),
(5, 'Rahim', 25000.00),
(101, 'Rahim', 25000.00);

--
-- Triggers `employee`
--
DELIMITER $$
CREATE TRIGGER `log_salary` AFTER UPDATE ON `employee` FOR EACH ROW BEGIN 
IF OLD.salary <> NEW.salary THEN 
INSERT INTO salary_audit(employee_id,old_salary, 
new_salary,changed_at) 
VALUES(OLD.id,OLD.salary,NEW.salary,NOW()); 
END IF; 
END
$$
DELIMITER ;
DELIMITER $$
CREATE TRIGGER `validate_salary` BEFORE UPDATE ON `employee` FOR EACH ROW BEGIN 
IF NEW.salary < 0 THEN 
SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Invalid salary'; 
END IF; 
END
$$
DELIMITER ;
DELIMITER $$
CREATE TRIGGER `validate_salary_insert` BEFORE INSERT ON `employee` FOR EACH ROW BEGIN
    IF NEW.salary < 0 THEN

        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Cannot insert negative salary';

    END IF;
END
$$
DELIMITER ;

-- --------------------------------------------------------

--
-- Table structure for table `salary_audit`
--

CREATE TABLE `salary_audit` (
  `audit_id` int(11) NOT NULL,
  `employee_id` int(11) DEFAULT NULL,
  `old_salary` decimal(10,2) DEFAULT NULL,
  `new_salary` decimal(10,2) DEFAULT NULL,
  `changed_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `salary_audit`
--

INSERT INTO `salary_audit` (`audit_id`, `employee_id`, `old_salary`, `new_salary`, `changed_at`) VALUES
(1, 1, 30000.00, 33000.00, '2026-12-02 14:06:35');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `employee`
--
ALTER TABLE `employee`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `salary_audit`
--
ALTER TABLE `salary_audit`
  ADD PRIMARY KEY (`audit_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `salary_audit`
--
ALTER TABLE `salary_audit`
  MODIFY `audit_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
