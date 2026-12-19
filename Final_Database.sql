CREATE DATABASE  IF NOT EXISTS `sportsmanagement` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;
USE `sportsmanagement`;
-- MySQL dump 10.13  Distrib 8.0.46, for Win64 (x86_64)
--
-- Host: localhost    Database: sportsmanagement
-- ------------------------------------------------------
-- Server version	8.0.46

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `booking`
--

DROP TABLE IF EXISTS `booking`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `booking` (
  `BookingID` varchar(10) NOT NULL,
  `FacilityID` varchar(10) NOT NULL,
  `TeamID` varchar(10) NOT NULL,
  `BookingDate` date NOT NULL,
  `StartTime` time NOT NULL,
  `EndTime` time NOT NULL,
  `Status` varchar(20) NOT NULL DEFAULT 'Pending',
  PRIMARY KEY (`BookingID`),
  KEY `FacilityID` (`FacilityID`),
  KEY `TeamID` (`TeamID`),
  CONSTRAINT `booking_ibfk_1` FOREIGN KEY (`FacilityID`) REFERENCES `facility` (`FacilityID`),
  CONSTRAINT `booking_ibfk_2` FOREIGN KEY (`TeamID`) REFERENCES `team` (`TeamID`),
  CONSTRAINT `booking_chk_1` CHECK ((`EndTime` > `StartTime`)),
  CONSTRAINT `booking_chk_2` CHECK ((`Status` in (_utf8mb4'Pending',_utf8mb4'Confirmed',_utf8mb4'Cancelled')))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `booking`
--

LOCK TABLES `booking` WRITE;
/*!40000 ALTER TABLE `booking` DISABLE KEYS */;
INSERT INTO `booking` VALUES ('B01','F01','T01','2026-12-01','09:00:00','10:00:00','Confirmed'),('B02','F01','T02','2026-12-01','10:00:00','11:00:00','Confirmed'),('B03','F02','T03','2026-12-02','09:00:00','11:00:00','Pending'),('B04','F03','T04','2026-12-08','12:00:00','13:00:00','Confirmed'),('B05','F04','T02','2026-12-10','09:00:00','10:00:00','Cancelled'),('B06','F02','T05','2026-12-02','12:00:00','13:00:00','Confirmed'),('B07','F04','T06','2026-12-03','09:00:00','10:00:00','Confirmed'),('B08','F01','T07','2026-12-04','14:00:00','15:00:00','Pending'),('B09','F05','T08','2026-12-05','09:00:00','10:00:00','Confirmed'),('B10','F06','T03','2026-12-06','10:00:00','12:00:00','Confirmed'),('B11','F06','T05','2026-12-06','12:00:00','14:00:00','Pending'),('B12','F03','T08','2026-12-07','15:00:00','16:00:00','Confirmed');
/*!40000 ALTER TABLE `booking` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `coach`
--

DROP TABLE IF EXISTS `coach`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `coach` (
  `CoachID` varchar(10) NOT NULL,
  `Name` varchar(100) NOT NULL,
  `Phone` varchar(20) NOT NULL,
  `Specialization` varchar(50) NOT NULL,
  PRIMARY KEY (`CoachID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `coach`
--

LOCK TABLES `coach` WRITE;
/*!40000 ALTER TABLE `coach` DISABLE KEYS */;
INSERT INTO `coach` VALUES ('C01','Ali Raza','0300-0000001','Football'),('C02','Bilal Ahmed','0300-0000002','Cricket'),('C03','Hina Malik','0300-0000003','Badminton'),('C04','Sara Khan','0300-0000004','Football'),('C05','Omar Farooq','0300-0000005','Cricket'),('C06','Ayesha Noor','0300-0000006','Badminton');
/*!40000 ALTER TABLE `coach` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `facility`
--

DROP TABLE IF EXISTS `facility`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `facility` (
  `FacilityID` varchar(10) NOT NULL,
  `FacilityName` varchar(100) NOT NULL,
  `Type` varchar(50) NOT NULL,
  `Capacity` int NOT NULL,
  `Location` varchar(100) NOT NULL,
  PRIMARY KEY (`FacilityID`),
  CONSTRAINT `facility_chk_1` CHECK ((`Capacity` > 0))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `facility`
--

LOCK TABLES `facility` WRITE;
/*!40000 ALTER TABLE `facility` DISABLE KEYS */;
INSERT INTO `facility` VALUES ('F01','Crescent Football Stadium','Football',1000,'Lahore'),('F02','Greenfield Cricket Ground','Cricket',800,'Lahore'),('F03','City Indoor Sports Hall','Badminton',100,'Lahore'),('F04','University Practice Field','Football',200,'Lahore'),('F05','Crescent Training Court','Badminton',60,'Lahore'),('F06','Riverside Cricket Academy','Cricket',300,'Lahore');
/*!40000 ALTER TABLE `facility` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Temporary view structure for view `footballteams`
--

DROP TABLE IF EXISTS `footballteams`;
/*!50001 DROP VIEW IF EXISTS `footballteams`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `footballteams` AS SELECT 
 1 AS `TeamID`,
 1 AS `TeamName`,
 1 AS `Sport`,
 1 AS `CoachID`*/;
SET character_set_client = @saved_cs_client;

--
-- Table structure for table `match`
--

DROP TABLE IF EXISTS `match`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `match` (
  `MatchID` varchar(10) NOT NULL,
  `TournamentID` varchar(10) NOT NULL,
  `FacilityID` varchar(10) NOT NULL,
  `Team1ID` varchar(10) NOT NULL,
  `Team2ID` varchar(10) NOT NULL,
  `MatchDate` date NOT NULL,
  `WinnerTeamID` varchar(10) DEFAULT NULL,
  PRIMARY KEY (`MatchID`),
  KEY `TournamentID` (`TournamentID`),
  KEY `FacilityID` (`FacilityID`),
  KEY `Team1ID` (`Team1ID`),
  KEY `Team2ID` (`Team2ID`),
  KEY `WinnerTeamID` (`WinnerTeamID`),
  CONSTRAINT `match_ibfk_1` FOREIGN KEY (`TournamentID`) REFERENCES `tournament` (`TournamentID`),
  CONSTRAINT `match_ibfk_2` FOREIGN KEY (`FacilityID`) REFERENCES `facility` (`FacilityID`),
  CONSTRAINT `match_ibfk_3` FOREIGN KEY (`Team1ID`) REFERENCES `team` (`TeamID`),
  CONSTRAINT `match_ibfk_4` FOREIGN KEY (`Team2ID`) REFERENCES `team` (`TeamID`),
  CONSTRAINT `match_ibfk_5` FOREIGN KEY (`WinnerTeamID`) REFERENCES `team` (`TeamID`),
  CONSTRAINT `match_chk_1` CHECK ((`Team1ID` <> `Team2ID`)),
  CONSTRAINT `match_chk_2` CHECK (((`WinnerTeamID` is null) or (`WinnerTeamID` in (`Team1ID`,`Team2ID`))))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `match`
--

LOCK TABLES `match` WRITE;
/*!40000 ALTER TABLE `match` DISABLE KEYS */;
INSERT INTO `match` VALUES ('M01','TR01','F01','T01','T02','2026-11-10','T01'),('M02','TR01','F04','T06','T07','2026-11-11','T06'),('M03','TR01','F01','T01','T06','2026-11-15','T06'),('M04','TR02','F01','T01','T07','2026-12-10',NULL),('M05','TR02','F04','T02','T06','2026-12-11',NULL),('M06','TR02','F01','T01','T02','2026-12-15',NULL),('M07','TR03','F02','T03','T05','2026-11-18','T03'),('M08','TR03','F06','T05','T03','2026-11-22','T05'),('M09','TR03','F02','T03','T05','2026-12-07',NULL),('M10','TR04','F03','T04','T08','2026-12-08',NULL),('M11','TR04','F05','T08','T04','2026-12-09',NULL),('M12','TR05','F01','T06','T07','2027-03-01',NULL);
/*!40000 ALTER TABLE `match` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `player`
--

DROP TABLE IF EXISTS `player`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `player` (
  `PlayerID` varchar(10) NOT NULL,
  `Name` varchar(100) NOT NULL,
  `DOB` date NOT NULL,
  `Gender` varchar(20) NOT NULL,
  `Phone` varchar(20) NOT NULL,
  `Email` varchar(120) NOT NULL,
  `TeamID` varchar(10) NOT NULL,
  PRIMARY KEY (`PlayerID`),
  KEY `TeamID` (`TeamID`),
  CONSTRAINT `player_ibfk_1` FOREIGN KEY (`TeamID`) REFERENCES `team` (`TeamID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `player`
--

LOCK TABLES `player` WRITE;
/*!40000 ALTER TABLE `player` DISABLE KEYS */;
INSERT INTO `player` VALUES ('P01','Ahmed Raza','2004-02-02','Male','0300-1000001','p01@example.com','T01'),('P02','Usman Malik','2005-03-03','Male','0300-1000002','p02@example.com','T01'),('P03','Hamza Iqbal','2006-04-04','Male','0300-1000003','p03@example.com','T01'),('P04','Saad Khan','2003-05-05','Male','0300-1000004','p04@example.com','T01'),('P05','Ali Abbas','2004-06-06','Male','0300-1000005','p05@example.com','T01'),('P06','Zain Shah','2005-07-07','Male','0300-1000006','p06@example.com','T02'),('P07','Bilal Hassan','2006-08-08','Male','0300-1000007','p07@example.com','T02'),('P08','Hassan Raza','2003-09-09','Male','0300-1000008','p08@example.com','T02'),('P09','Farhan Akram','2004-10-10','Male','0300-1000009','p09@example.com','T02'),('P10','Umair Khan','2005-11-11','Male','0300-1000010','p10@example.com','T02'),('P11','Asad Malik','2006-12-12','Male','0300-1000011','p11@example.com','T03'),('P12','Salman Raza','2003-01-13','Male','0300-1000012','p12@example.com','T03'),('P13','Abdullah Shah','2004-02-14','Male','0300-1000013','p13@example.com','T03'),('P14','Huzaifa Ali','2005-03-15','Male','0300-1000014','p14@example.com','T03'),('P15','Danish Iqbal','2006-04-16','Male','0300-1000015','p15@example.com','T03'),('P16','Hina Aslam','2003-05-17','Female','0300-1000016','p16@example.com','T04'),('P17','Amna Khalid','2004-06-18','Female','0300-1000017','p17@example.com','T04'),('P18','Maryam Noor','2005-07-19','Female','0300-1000018','p18@example.com','T04'),('P19','Sana Javed','2006-08-20','Female','0300-1000019','p19@example.com','T04'),('P20','Imran Ahmed','2003-09-21','Male','0300-1000020','p20@example.com','T05'),('P21','Rehan Khan','2004-10-22','Male','0300-1000021','p21@example.com','T05'),('P22','Kamran Ali','2005-11-23','Male','0300-1000022','p22@example.com','T05'),('P23','Shahzaib Noor','2006-12-24','Male','0300-1000023','p23@example.com','T05'),('P24','Talha Raza','2003-01-25','Male','0300-1000024','p24@example.com','T05'),('P25','Fahad Mir','2004-02-01','Male','0300-1000025','p25@example.com','T06'),('P26','Ammar Sheikh','2005-03-02','Male','0300-1000026','p26@example.com','T06'),('P27','Haris Butt','2006-04-03','Male','0300-1000027','p27@example.com','T06'),('P28','Junaid Akram','2003-05-04','Male','0300-1000028','p28@example.com','T06'),('P29','Iqra Malik','2004-06-05','Female','0300-1000029','p29@example.com','T08'),('P30','Zoya Khan','2005-07-06','Female','0300-1000030','p30@example.com','T08'),('P31','Anum Shah','2006-08-07','Female','0300-1000031','p31@example.com','T08'),('P32','Rabia Ahmed','2003-09-08','Female','0300-1000032','p32@example.com','T08');
/*!40000 ALTER TABLE `player` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Temporary view structure for view `playerdetails`
--

DROP TABLE IF EXISTS `playerdetails`;
/*!50001 DROP VIEW IF EXISTS `playerdetails`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `playerdetails` AS SELECT 
 1 AS `PlayerID`,
 1 AS `Name`,
 1 AS `TeamName`,
 1 AS `CoachName`,
 1 AS `Age`*/;
SET character_set_client = @saved_cs_client;

--
-- Table structure for table `registration`
--

DROP TABLE IF EXISTS `registration`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `registration` (
  `TeamID` varchar(10) NOT NULL,
  `TournamentID` varchar(10) NOT NULL,
  `RegDate` date NOT NULL,
  `Fee` decimal(10,2) NOT NULL,
  PRIMARY KEY (`TeamID`,`TournamentID`),
  KEY `TournamentID` (`TournamentID`),
  CONSTRAINT `registration_ibfk_1` FOREIGN KEY (`TeamID`) REFERENCES `team` (`TeamID`),
  CONSTRAINT `registration_ibfk_2` FOREIGN KEY (`TournamentID`) REFERENCES `tournament` (`TournamentID`),
  CONSTRAINT `registration_chk_1` CHECK ((`Fee` >= 0))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `registration`
--

LOCK TABLES `registration` WRITE;
/*!40000 ALTER TABLE `registration` DISABLE KEYS */;
INSERT INTO `registration` VALUES ('T01','TR01','2026-11-01',1000.00),('T01','TR02','2026-11-22',1500.00),('T01','TR05','2026-11-25',1200.00),('T02','TR01','2026-11-01',1100.00),('T02','TR02','2026-11-22',1600.00),('T02','TR05','2026-11-25',1300.00),('T03','TR03','2026-11-10',2000.00),('T04','TR04','2026-11-22',800.00),('T05','TR03','2026-11-10',2100.00),('T06','TR01','2026-11-01',1200.00),('T06','TR02','2026-11-22',1700.00),('T06','TR05','2026-11-25',1400.00),('T07','TR01','2026-11-01',1300.00),('T07','TR02','2026-11-22',1800.00),('T07','TR05','2026-11-25',1500.00),('T08','TR04','2026-11-22',900.00);
/*!40000 ALTER TABLE `registration` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `team`
--

DROP TABLE IF EXISTS `team`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `team` (
  `TeamID` varchar(10) NOT NULL,
  `TeamName` varchar(100) NOT NULL,
  `Sport` varchar(50) NOT NULL,
  `CoachID` varchar(10) NOT NULL,
  PRIMARY KEY (`TeamID`),
  KEY `CoachID` (`CoachID`),
  CONSTRAINT `team_ibfk_1` FOREIGN KEY (`CoachID`) REFERENCES `coach` (`CoachID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `team`
--

LOCK TABLES `team` WRITE;
/*!40000 ALTER TABLE `team` DISABLE KEYS */;
INSERT INTO `team` VALUES ('T01','Lahore Lions','Football','C01'),('T02','Islamabad Eagles','Football','C01'),('T03','Faisalabad Falcons','Cricket','C02'),('T04','Rawalpindi Stars','Badminton','C03'),('T05','Multan Tigers','Cricket','C05'),('T06','Sialkot Warriors','Football','C04'),('T07','Sheikhupura United','Football','C04'),('T08','Gujranwala Shuttlers','Badminton','C06');
/*!40000 ALTER TABLE `team` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tournament`
--

DROP TABLE IF EXISTS `tournament`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tournament` (
  `TournamentID` varchar(10) NOT NULL,
  `TournamentName` varchar(120) NOT NULL,
  `Sport` varchar(50) NOT NULL,
  `StartDate` date NOT NULL,
  `EndDate` date NOT NULL,
  PRIMARY KEY (`TournamentID`),
  CONSTRAINT `tournament_chk_1` CHECK ((`EndDate` >= `StartDate`))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tournament`
--

LOCK TABLES `tournament` WRITE;
/*!40000 ALTER TABLE `tournament` DISABLE KEYS */;
INSERT INTO `tournament` VALUES ('TR01','Inter-University Football Cup','Football','2026-11-10','2026-11-15'),('TR02','Winter Football Cup','Football','2026-12-10','2026-12-15'),('TR03','Punjab Cricket Cup','Cricket','2026-11-18','2026-12-07'),('TR04','Badminton Open','Badminton','2026-12-08','2026-12-09'),('TR05','Spring Football Cup','Football','2027-03-01','2027-03-05');
/*!40000 ALTER TABLE `tournament` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Temporary view structure for view `tournamentsummary`
--

DROP TABLE IF EXISTS `tournamentsummary`;
/*!50001 DROP VIEW IF EXISTS `tournamentsummary`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `tournamentsummary` AS SELECT 
 1 AS `TournamentID`,
 1 AS `TournamentName`,
 1 AS `Teams`,
 1 AS `Revenue`*/;
SET character_set_client = @saved_cs_client;

--
-- Table structure for table `tournamentsummarycache`
--

DROP TABLE IF EXISTS `tournamentsummarycache`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tournamentsummarycache` (
  `TournamentID` varchar(10) NOT NULL,
  `TournamentName` varchar(120) NOT NULL,
  `Teams` bigint NOT NULL,
  `Revenue` decimal(14,2) NOT NULL,
  PRIMARY KEY (`TournamentID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tournamentsummarycache`
--

LOCK TABLES `tournamentsummarycache` WRITE;
/*!40000 ALTER TABLE `tournamentsummarycache` DISABLE KEYS */;
INSERT INTO `tournamentsummarycache` VALUES ('TR01','Inter-University Football Cup',4,4600.00),('TR02','Winter Football Cup',4,6600.00),('TR03','Punjab Cricket Cup',2,4100.00),('TR04','Badminton Open',2,1700.00),('TR05','Spring Football Cup',4,5400.00);
/*!40000 ALTER TABLE `tournamentsummarycache` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping events for database 'sportsmanagement'
--

--
-- Dumping routines for database 'sportsmanagement'
--

--
-- Final view structure for view `footballteams`
--

/*!50001 DROP VIEW IF EXISTS `footballteams`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `footballteams` AS select `team`.`TeamID` AS `TeamID`,`team`.`TeamName` AS `TeamName`,`team`.`Sport` AS `Sport`,`team`.`CoachID` AS `CoachID` from `team` where (`team`.`Sport` = 'Football') */
/*!50002 WITH CASCADED CHECK OPTION */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `playerdetails`
--

/*!50001 DROP VIEW IF EXISTS `playerdetails`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `playerdetails` AS select `p`.`PlayerID` AS `PlayerID`,`p`.`Name` AS `Name`,`t`.`TeamName` AS `TeamName`,`c`.`Name` AS `CoachName`,timestampdiff(YEAR,`p`.`DOB`,curdate()) AS `Age` from ((`player` `p` join `team` `t` on((`p`.`TeamID` = `t`.`TeamID`))) join `coach` `c` on((`t`.`CoachID` = `c`.`CoachID`))) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `tournamentsummary`
--

/*!50001 DROP VIEW IF EXISTS `tournamentsummary`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `tournamentsummary` AS select `t`.`TournamentID` AS `TournamentID`,`t`.`TournamentName` AS `TournamentName`,count(`r`.`TeamID`) AS `Teams`,coalesce(sum(`r`.`Fee`),0) AS `Revenue` from (`tournament` `t` left join `registration` `r` on((`r`.`TournamentID` = `t`.`TournamentID`))) group by `t`.`TournamentID`,`t`.`TournamentName` */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-11-26 23:51:54
