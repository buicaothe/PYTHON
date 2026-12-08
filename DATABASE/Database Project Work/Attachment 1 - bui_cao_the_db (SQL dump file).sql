-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Nov 16, 2026 at 02:04 PM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `bui_cao_the_db`
--

-- --------------------------------------------------------

--
-- Table structure for table `department`
--

CREATE TABLE `department` (
  `DeptAbbr` varchar(3) NOT NULL,
  `DepartmentName` varchar(80) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `department`
--

INSERT INTO `department` (`DeptAbbr`, `DepartmentName`) VALUES
('ADM', 'Administration & Legal'),
('ARC', 'Architectural Design'),
('FIN', 'Finance & Accounting'),
('HRD', 'Human Resources Department'),
('ICT', 'Smart Building & Automation'),
('MEP', 'Mechanical, Electrical & Energy Systems'),
('PMO', 'Project Management Office'),
('STR', 'Structural Engineering');

-- --------------------------------------------------------

--
-- Table structure for table `employee`
--

CREATE TABLE `employee` (
  `EmployeeID` int(11) NOT NULL,
  `EmployeeName` varchar(80) NOT NULL,
  `JobTitle` varchar(80) NOT NULL,
  `HourlyRate` decimal(6,2) NOT NULL,
  `DeptAbbr` varchar(3) NOT NULL,
  `ReportsTo` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `employee`
--

INSERT INTO `employee` (`EmployeeID`, `EmployeeName`, `JobTitle`, `HourlyRate`, `DeptAbbr`, `ReportsTo`) VALUES
(1, 'Bui Cao The', 'Managing Director', 48.00, 'PMO', NULL),
(2, 'Mikko Rantanen', 'Senior Project Manager', 36.00, 'PMO', 1),
(3, 'Laura Heikkinen', 'Lead Architect', 32.00, 'ARC', 1),
(4, 'Juho Nieminen', 'Interior Architect', 24.00, 'ARC', 3),
(5, 'Nguyen Van An', 'Senior Structural Consultant', 32.00, 'STR', 1),
(6, 'Pekka Makinen', 'Structural Designer', 23.00, 'STR', 5),
(7, 'Tran Thi Mai', 'Lead MEP Engineer', 30.00, 'MEP', 1),
(8, 'Aleksi Laine', 'HVAC Energy Specialist', 23.00, 'MEP', 7),
(9, 'Eero Lehtinen', 'Electrical & Solar Engineer', 21.00, 'MEP', 7),
(10, 'Sofia Koskinen', 'BIM & Automation Engineer', 26.00, 'ICT', 1),
(11, 'Minna Jarvinen', 'Project Coordinator', 19.00, 'PMO', 2),
(12, 'Leena Virtanen', 'Procurement & Contract Admin', 17.00, 'ADM', 2),
(13, 'Tuomas Salo', 'Junior Architect', 18.50, 'ARC', 3),
(14, 'Antti Aalto', 'Junior Civil Modeler', 17.50, 'STR', 5);

-- --------------------------------------------------------

--
-- Table structure for table `is_involved_in`
--

CREATE TABLE `is_involved_in` (
  `ProjectID` varchar(10) NOT NULL,
  `EmployeeID` int(11) NOT NULL,
  `ActualHour` decimal(6,1) NOT NULL DEFAULT 0.0,
  `Start` date NOT NULL,
  `End` date NOT NULL,
  `PlannedHour` decimal(6,1) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `is_involved_in`
--

INSERT INTO `is_involved_in` (`ProjectID`, `EmployeeID`, `ActualHour`, `Start`, `End`, `PlannedHour`) VALUES
('PR001', 1, 175.0, '2024-01-15', '2024-12-20', 160.0),
('PR001', 2, 310.0, '2024-01-15', '2024-12-20', 320.0),
('PR001', 3, 240.0, '2024-02-01', '2024-08-30', 220.0),
('PR001', 5, 295.0, '2024-03-01', '2024-10-31', 280.0),
('PR001', 7, 175.0, '2024-04-01', '2024-11-30', 180.0),
('PR001', 11, 210.0, '2024-01-15', '2024-12-20', 200.0),
('PR002', 1, 95.0, '2024-02-01', '2024-11-15', 100.0),
('PR002', 2, 260.0, '2024-02-01', '2024-11-15', 250.0),
('PR002', 4, 115.0, '2024-03-01', '2024-07-31', 120.0),
('PR002', 6, 210.0, '2024-03-15', '2024-09-30', 200.0),
('PR002', 8, 150.0, '2024-04-01', '2024-10-15', 160.0),
('PR002', 12, 140.0, '2024-02-01', '2024-11-15', 140.0),
('PR003', 1, 75.0, '2024-03-01', '2024-09-30', 80.0),
('PR003', 5, 195.0, '2024-03-01', '2024-08-31', 190.0),
('PR003', 6, 180.0, '2024-03-15', '2024-09-15', 170.0),
('PR003', 9, 105.0, '2024-04-01', '2024-07-31', 110.0),
('PR003', 14, 160.0, '2024-04-01', '2024-09-30', 150.0),
('PR004', 3, 135.0, '2024-04-01', '2024-08-31', 140.0),
('PR004', 4, 170.0, '2024-04-15', '2024-08-15', 160.0),
('PR004', 11, 75.0, '2024-04-01', '2024-08-31', 80.0),
('PR004', 13, 125.0, '2024-04-01', '2024-08-31', 130.0),
('PR005', 1, 110.0, '2024-05-01', '2024-12-31', 120.0),
('PR005', 3, 190.0, '2024-05-01', '2024-10-31', 180.0),
('PR005', 7, 155.0, '2024-05-15', '2024-11-30', 160.0),
('PR005', 8, 145.0, '2024-06-01', '2024-11-30', 140.0),
('PR005', 10, 230.0, '2024-05-01', '2024-12-15', 210.0),
('PR005', 12, 95.0, '2024-05-01', '2024-12-31', 100.0),
('PR006', 2, 280.0, '2024-06-01', '2025-03-31', 300.0),
('PR006', 3, 210.0, '2024-06-01', '2024-12-31', 200.0),
('PR006', 5, 275.0, '2024-07-01', '2025-02-28', 260.0),
('PR006', 7, 185.0, '2024-07-15', '2025-01-31', 190.0),
('PR006', 13, 160.0, '2024-06-01', '2024-12-31', 150.0),
('PR006', 14, 190.0, '2024-07-01', '2025-02-28', 180.0),
('PR007', 5, 205.0, '2024-07-01', '2025-01-31', 210.0),
('PR007', 7, 250.0, '2024-07-01', '2025-01-31', 240.0),
('PR007', 8, 180.0, '2024-08-01', '2024-12-31', 190.0),
('PR007', 10, 270.0, '2024-07-15', '2025-01-15', 250.0),
('PR007', 11, 115.0, '2024-07-01', '2025-01-31', 110.0),
('PR008', 2, 160.0, '2024-08-01', '2025-02-28', 180.0),
('PR008', 4, 150.0, '2024-08-15', '2024-12-15', 140.0),
('PR008', 6, 155.0, '2024-09-01', '2025-01-31', 160.0),
('PR008', 10, 125.0, '2024-08-01', '2025-02-15', 130.0),
('PR009', 1, 140.0, '2024-09-01', '2025-05-31', 150.0),
('PR009', 3, 220.0, '2024-09-01', '2025-03-31', 210.0),
('PR009', 6, 185.0, '2024-10-01', '2025-04-30', 190.0),
('PR009', 9, 120.0, '2024-10-15', '2025-03-15', 130.0),
('PR009', 13, 175.0, '2024-09-01', '2025-04-30', 160.0),
('PR010', 3, 110.0, '2024-10-01', '2025-02-28', 120.0),
('PR010', 4, 95.0, '2024-10-15', '2025-01-31', 100.0),
('PR010', 11, 65.0, '2024-10-01', '2025-02-28', 70.0);

-- --------------------------------------------------------

--
-- Table structure for table `previous_experience`
--

CREATE TABLE `previous_experience` (
  `EmployeeID` int(11) NOT NULL,
  `ExperienceNo` int(11) NOT NULL,
  `StartDate` date NOT NULL,
  `TotalHour` int(11) NOT NULL,
  `ProjectDone` varchar(120) NOT NULL,
  `JobTitle` varchar(50) NOT NULL,
  `EndDate` date NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `previous_experience`
--

INSERT INTO `previous_experience` (`EmployeeID`, `ExperienceNo`, `StartDate`, `TotalHour`, `ProjectDone`, `JobTitle`, `EndDate`) VALUES
(1, 1, '2015-02-01', 4200, 'Thu Thiem Cable Bridge', 'Site Engineer', '2018-05-30'),
(1, 2, '2018-06-01', 5100, 'Landmark 81 Foundation & Tower', 'Senior Project Engineer', '2021-12-15'),
(2, 1, '2017-03-01', 4800, 'Tripla Mall Complex Helsinki', 'Project Manager', '2020-09-30'),
(3, 1, '2016-08-01', 2900, 'Oodi Central Library Facade', 'Architect', '2018-11-20'),
(4, 1, '2021-02-01', 1800, 'Sokos Hotel Kupittaa Modernization', 'Assistant Architect', '2022-07-31'),
(5, 1, '2017-09-01', 5200, 'Hanoi Metro Line 3 Elevated Stations', 'Structural Engineer', '2021-06-30'),
(6, 1, '2021-10-01', 1600, 'Mylly Raisio Retail Expansion', 'Steel Modeler', '2022-12-10'),
(7, 1, '2015-04-01', 3800, 'Da Nang International Airport Terminal 2', 'MEP Designer', '2017-08-15'),
(8, 1, '2019-01-10', 3600, 'Turku University Hospital Wing T3', 'HVAC Specialist', '2021-11-30'),
(9, 1, '2020-03-15', 2100, 'Meyer Turku Cruise Ship Assembling Dock', 'Plumbing Tech', '2021-08-20'),
(10, 1, '2021-05-01', 2400, 'Otaniemi Aalto University Energy Lab', 'BIM Tech', '2023-04-30'),
(11, 1, '2022-01-10', 1400, 'Skanssi Solar Park Planning Phase', 'Office Admin', '2023-02-28'),
(13, 1, '2022-06-01', 1200, 'Paimio Sanatorium Preservation Study', 'Trainee Architect', '2023-05-31'),
(14, 1, '2022-08-01', 1500, 'Raisio Ring Road Overpass', 'CAD Drafter', '2023-07-31');

-- --------------------------------------------------------

--
-- Table structure for table `project`
--

CREATE TABLE `project` (
  `ProjectID` varchar(10) NOT NULL,
  `ProjectName` varchar(100) NOT NULL,
  `Architectural` tinyint(1) NOT NULL DEFAULT 1,
  `Engineering` tinyint(1) NOT NULL DEFAULT 1,
  `ProjectLocation` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `project`
--

INSERT INTO `project` (`ProjectID`, `ProjectName`, `Architectural`, `Engineering`, `ProjectLocation`) VALUES
('PR001', 'Chateau Saigon Eco-Apartments', 1, 1, 'HCMC, Vietnam'),
('PR002', 'Kesko Logistics Hub Carbon-Neutral Reno', 1, 1, 'Helsinki, Finland'),
('PR003', 'Nummenpakka Low-Emission Road Network', 0, 1, 'Turku, Finland'),
('PR004', 'Ruissalo Solar Villa Retrofit', 1, 0, 'Turku, Finland'),
('PR005', 'Kupittaa ICT-City Smart Office Wing', 1, 1, 'Turku, Finland'),
('PR006', 'Aura Riverside Geothermal Complex', 1, 1, 'Turku, Finland'),
('PR007', 'Espoo Sustainable Hyperscale Data Center', 0, 1, 'Espoo, Finland'),
('PR008', 'Tampere Timber Tramway Terminus', 1, 1, 'Tampere, Finland'),
('PR009', 'Linnanfalti Green Kindergarten', 1, 1, 'Turku, Finland'),
('PR010', 'Naantali Maritime Terminal Glass Facade', 1, 0, 'Naantali, Finland');

-- --------------------------------------------------------

--
-- Stand-in structure for view `v_project_payroll_summary`
-- (See below for the actual view)
--
CREATE TABLE `v_project_payroll_summary` (
`ProjectID` varchar(10)
,`ProjectName` varchar(100)
,`EmployeeID` int(11)
,`EmployeeName` varchar(80)
,`HourlyRate` decimal(6,2)
,`PlannedHour` decimal(6,1)
,`ActualHour` decimal(6,1)
,`PlannedSalary` decimal(12,2)
,`ActualSalary` decimal(12,2)
,`BudgetVariance` decimal(13,2)
);

-- --------------------------------------------------------

--
-- Structure for view `v_project_payroll_summary`
--
DROP TABLE IF EXISTS `v_project_payroll_summary`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `v_project_payroll_summary`  AS SELECT `p`.`ProjectID` AS `ProjectID`, `p`.`ProjectName` AS `ProjectName`, `e`.`EmployeeID` AS `EmployeeID`, `e`.`EmployeeName` AS `EmployeeName`, `e`.`HourlyRate` AS `HourlyRate`, `inv`.`PlannedHour` AS `PlannedHour`, `inv`.`ActualHour` AS `ActualHour`, round(`inv`.`PlannedHour` * `e`.`HourlyRate`,2) AS `PlannedSalary`, round(`inv`.`ActualHour` * `e`.`HourlyRate`,2) AS `ActualSalary`, round((`inv`.`ActualHour` - `inv`.`PlannedHour`) * `e`.`HourlyRate`,2) AS `BudgetVariance` FROM ((`is_involved_in` `inv` join `employee` `e` on(`inv`.`EmployeeID` = `e`.`EmployeeID`)) join `project` `p` on(`inv`.`ProjectID` = `p`.`ProjectID`)) ;

--
-- Indexes for dumped tables
--

--
-- Indexes for table `department`
--
ALTER TABLE `department`
  ADD PRIMARY KEY (`DeptAbbr`);

--
-- Indexes for table `employee`
--
ALTER TABLE `employee`
  ADD PRIMARY KEY (`EmployeeID`),
  ADD KEY `fk_emp_dept` (`DeptAbbr`),
  ADD KEY `fk_emp_reports` (`ReportsTo`);

--
-- Indexes for table `is_involved_in`
--
ALTER TABLE `is_involved_in`
  ADD PRIMARY KEY (`ProjectID`,`EmployeeID`),
  ADD KEY `fk_inv_emp` (`EmployeeID`);

--
-- Indexes for table `previous_experience`
--
ALTER TABLE `previous_experience`
  ADD PRIMARY KEY (`EmployeeID`,`ExperienceNo`);

--
-- Indexes for table `project`
--
ALTER TABLE `project`
  ADD PRIMARY KEY (`ProjectID`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `employee`
--
ALTER TABLE `employee`
  MODIFY `EmployeeID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `employee`
--
ALTER TABLE `employee`
  ADD CONSTRAINT `fk_emp_dept` FOREIGN KEY (`DeptAbbr`) REFERENCES `department` (`DeptAbbr`) ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_emp_reports` FOREIGN KEY (`ReportsTo`) REFERENCES `employee` (`EmployeeID`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Constraints for table `is_involved_in`
--
ALTER TABLE `is_involved_in`
  ADD CONSTRAINT `fk_inv_emp` FOREIGN KEY (`EmployeeID`) REFERENCES `employee` (`EmployeeID`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_inv_proj` FOREIGN KEY (`ProjectID`) REFERENCES `project` (`ProjectID`) ON UPDATE CASCADE;

--
-- Constraints for table `previous_experience`
--
ALTER TABLE `previous_experience`
  ADD CONSTRAINT `fk_exp_emp` FOREIGN KEY (`EmployeeID`) REFERENCES `employee` (`EmployeeID`) ON DELETE CASCADE ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
