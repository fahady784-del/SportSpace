-- Final fictional demonstration data. Replaces ALL records in eight main tables.
-- Run with stop-on-error enabled. If any error occurs, execute ROLLBACK; in the same session.
-- Keep Database_Backup.sql. Do not run against a production database.
USE `sportsmanagement`;
SET @old_safe_updates = @@SQL_SAFE_UPDATES;
SET SQL_SAFE_UPDATES = 0;
START TRANSACTION;
DELETE FROM `booking`;
DELETE FROM `match`;
DELETE FROM `registration`;
DELETE FROM `player`;
DELETE FROM `team`;
DELETE FROM `coach`;
DELETE FROM `facility`;
DELETE FROM `tournament`;
DELETE FROM `tournamentsummarycache`;

INSERT INTO `coach` (CoachID,Name,Phone,Specialization) VALUES
('C01', 'Ali Raza', '0300-0000001', 'Football'),
('C02', 'Bilal Ahmed', '0300-0000002', 'Cricket'),
('C03', 'Hina Malik', '0300-0000003', 'Badminton'),
('C04', 'Sara Khan', '0300-0000004', 'Football'),
('C05', 'Omar Farooq', '0300-0000005', 'Cricket'),
('C06', 'Ayesha Noor', '0300-0000006', 'Badminton');

INSERT INTO `team` (TeamID,TeamName,Sport,CoachID) VALUES
('T01', 'Lahore Lions', 'Football', 'C01'),
('T02', 'Islamabad Eagles', 'Football', 'C01'),
('T03', 'Faisalabad Falcons', 'Cricket', 'C02'),
('T04', 'Rawalpindi Stars', 'Badminton', 'C03'),
('T05', 'Multan Tigers', 'Cricket', 'C05'),
('T06', 'Sialkot Warriors', 'Football', 'C04'),
('T07', 'Sheikhupura United', 'Football', 'C04'),
('T08', 'Gujranwala Shuttlers', 'Badminton', 'C06');

INSERT INTO `player` (PlayerID,Name,DOB,Gender,Phone,Email,TeamID) VALUES
('P01', 'Ahmed Raza', '2004-02-02', 'Male', '0300-1000001', 'p01@example.com', 'T01'),
('P02', 'Usman Malik', '2005-03-03', 'Male', '0300-1000002', 'p02@example.com', 'T01'),
('P03', 'Hamza Iqbal', '2006-04-04', 'Male', '0300-1000003', 'p03@example.com', 'T01'),
('P04', 'Saad Khan', '2003-05-05', 'Male', '0300-1000004', 'p04@example.com', 'T01'),
('P05', 'Ali Abbas', '2004-06-06', 'Male', '0300-1000005', 'p05@example.com', 'T01'),
('P06', 'Zain Shah', '2005-07-07', 'Male', '0300-1000006', 'p06@example.com', 'T02'),
('P07', 'Bilal Hassan', '2006-08-08', 'Male', '0300-1000007', 'p07@example.com', 'T02'),
('P08', 'Hassan Raza', '2003-09-09', 'Male', '0300-1000008', 'p08@example.com', 'T02'),
('P09', 'Farhan Akram', '2004-10-10', 'Male', '0300-1000009', 'p09@example.com', 'T02'),
('P10', 'Umair Khan', '2005-11-11', 'Male', '0300-1000010', 'p10@example.com', 'T02'),
('P11', 'Asad Malik', '2006-12-12', 'Male', '0300-1000011', 'p11@example.com', 'T03'),
('P12', 'Salman Raza', '2003-01-13', 'Male', '0300-1000012', 'p12@example.com', 'T03'),
('P13', 'Abdullah Shah', '2004-02-14', 'Male', '0300-1000013', 'p13@example.com', 'T03'),
('P14', 'Huzaifa Ali', '2005-03-15', 'Male', '0300-1000014', 'p14@example.com', 'T03'),
('P15', 'Danish Iqbal', '2006-04-16', 'Male', '0300-1000015', 'p15@example.com', 'T03'),
('P16', 'Hina Aslam', '2003-05-17', 'Female', '0300-1000016', 'p16@example.com', 'T04'),
('P17', 'Amna Khalid', '2004-06-18', 'Female', '0300-1000017', 'p17@example.com', 'T04'),
('P18', 'Maryam Noor', '2005-07-19', 'Female', '0300-1000018', 'p18@example.com', 'T04'),
('P19', 'Sana Javed', '2006-08-20', 'Female', '0300-1000019', 'p19@example.com', 'T04'),
('P20', 'Imran Ahmed', '2003-09-21', 'Male', '0300-1000020', 'p20@example.com', 'T05'),
('P21', 'Rehan Khan', '2004-10-22', 'Male', '0300-1000021', 'p21@example.com', 'T05'),
('P22', 'Kamran Ali', '2005-11-23', 'Male', '0300-1000022', 'p22@example.com', 'T05'),
('P23', 'Shahzaib Noor', '2006-12-24', 'Male', '0300-1000023', 'p23@example.com', 'T05'),
('P24', 'Talha Raza', '2003-01-25', 'Male', '0300-1000024', 'p24@example.com', 'T05'),
('P25', 'Fahad Mir', '2004-02-01', 'Male', '0300-1000025', 'p25@example.com', 'T06'),
('P26', 'Ammar Sheikh', '2005-03-02', 'Male', '0300-1000026', 'p26@example.com', 'T06'),
('P27', 'Haris Butt', '2006-04-03', 'Male', '0300-1000027', 'p27@example.com', 'T06'),
('P28', 'Junaid Akram', '2003-05-04', 'Male', '0300-1000028', 'p28@example.com', 'T06'),
('P29', 'Iqra Malik', '2004-06-05', 'Female', '0300-1000029', 'p29@example.com', 'T08'),
('P30', 'Zoya Khan', '2005-07-06', 'Female', '0300-1000030', 'p30@example.com', 'T08'),
('P31', 'Anum Shah', '2006-08-07', 'Female', '0300-1000031', 'p31@example.com', 'T08'),
('P32', 'Rabia Ahmed', '2003-09-08', 'Female', '0300-1000032', 'p32@example.com', 'T08');

INSERT INTO `facility` (FacilityID,FacilityName,Type,Capacity,Location) VALUES
('F01', 'Crescent Football Stadium', 'Football', 1000, 'Lahore'),
('F02', 'Greenfield Cricket Ground', 'Cricket', 800, 'Lahore'),
('F03', 'City Indoor Sports Hall', 'Badminton', 100, 'Lahore'),
('F04', 'University Practice Field', 'Football', 200, 'Lahore'),
('F05', 'Crescent Training Court', 'Badminton', 60, 'Lahore'),
('F06', 'Riverside Cricket Academy', 'Cricket', 300, 'Lahore');

INSERT INTO `tournament` (TournamentID,TournamentName,Sport,StartDate,EndDate) VALUES
('TR01', 'Inter-University Football Cup', 'Football', '2026-11-10', '2026-11-15'),
('TR02', 'Winter Football Cup', 'Football', '2026-12-10', '2026-12-15'),
('TR03', 'Punjab Cricket Cup', 'Cricket', '2026-11-18', '2026-12-07'),
('TR04', 'Badminton Open', 'Badminton', '2026-12-08', '2026-12-09'),
('TR05', 'Spring Football Cup', 'Football', '2027-03-01', '2027-03-05');

INSERT INTO `registration` (TeamID,TournamentID,RegDate,Fee) VALUES
('T01', 'TR01', '2026-11-01', 1000),
('T02', 'TR01', '2026-11-01', 1100),
('T06', 'TR01', '2026-11-01', 1200),
('T07', 'TR01', '2026-11-01', 1300),
('T01', 'TR02', '2026-11-22', 1500),
('T02', 'TR02', '2026-11-22', 1600),
('T06', 'TR02', '2026-11-22', 1700),
('T07', 'TR02', '2026-11-22', 1800),
('T03', 'TR03', '2026-11-10', 2000),
('T05', 'TR03', '2026-11-10', 2100),
('T04', 'TR04', '2026-11-22', 800),
('T08', 'TR04', '2026-11-22', 900),
('T01', 'TR05', '2026-11-25', 1200),
('T02', 'TR05', '2026-11-25', 1300),
('T06', 'TR05', '2026-11-25', 1400),
('T07', 'TR05', '2026-11-25', 1500);

INSERT INTO `match` (MatchID,TournamentID,FacilityID,Team1ID,Team2ID,MatchDate,WinnerTeamID) VALUES
('M01', 'TR01', 'F01', 'T01', 'T02', '2026-11-10', 'T01'),
('M02', 'TR01', 'F04', 'T06', 'T07', '2026-11-11', 'T06'),
('M03', 'TR01', 'F01', 'T01', 'T06', '2026-11-15', 'T06'),
('M04', 'TR02', 'F01', 'T01', 'T07', '2026-12-10', NULL),
('M05', 'TR02', 'F04', 'T02', 'T06', '2026-12-11', NULL),
('M06', 'TR02', 'F01', 'T01', 'T02', '2026-12-15', NULL),
('M07', 'TR03', 'F02', 'T03', 'T05', '2026-11-18', 'T03'),
('M08', 'TR03', 'F06', 'T05', 'T03', '2026-11-22', 'T05'),
('M09', 'TR03', 'F02', 'T03', 'T05', '2026-12-07', NULL),
('M10', 'TR04', 'F03', 'T04', 'T08', '2026-12-08', NULL),
('M11', 'TR04', 'F05', 'T08', 'T04', '2026-12-09', NULL),
('M12', 'TR05', 'F01', 'T06', 'T07', '2027-03-01', NULL);

INSERT INTO `booking` (BookingID,FacilityID,TeamID,BookingDate,StartTime,EndTime,Status) VALUES
('B01', 'F01', 'T01', '2026-12-01', '09:00', '10:00', 'Confirmed'),
('B02', 'F01', 'T02', '2026-12-01', '10:00', '11:00', 'Confirmed'),
('B03', 'F02', 'T03', '2026-12-02', '09:00', '11:00', 'Pending'),
('B04', 'F03', 'T04', '2026-12-08', '12:00', '13:00', 'Confirmed'),
('B05', 'F04', 'T02', '2026-12-10', '09:00', '10:00', 'Cancelled'),
('B06', 'F02', 'T05', '2026-12-02', '12:00', '13:00', 'Confirmed'),
('B07', 'F04', 'T06', '2026-12-03', '09:00', '10:00', 'Confirmed'),
('B08', 'F01', 'T07', '2026-12-04', '14:00', '15:00', 'Pending'),
('B09', 'F05', 'T08', '2026-12-05', '09:00', '10:00', 'Confirmed'),
('B10', 'F06', 'T03', '2026-12-06', '10:00', '12:00', 'Confirmed'),
('B11', 'F06', 'T05', '2026-12-06', '12:00', '14:00', 'Pending'),
('B12', 'F03', 'T08', '2026-12-07', '15:00', '16:00', 'Confirmed');
INSERT INTO `tournamentsummarycache` (`TournamentID`,`TournamentName`,`Teams`,`Revenue`) SELECT `TournamentID`,`TournamentName`,`Teams`,`Revenue` FROM `tournamentsummary`;
COMMIT;
SET SQL_SAFE_UPDATES = @old_safe_updates;

-- Verify counts
SELECT 'coach' AS TableName, COUNT(*) AS Total FROM `coach`
UNION ALL
SELECT 'team' AS TableName, COUNT(*) AS Total FROM `team`
UNION ALL
SELECT 'player' AS TableName, COUNT(*) AS Total FROM `player`
UNION ALL
SELECT 'facility' AS TableName, COUNT(*) AS Total FROM `facility`
UNION ALL
SELECT 'tournament' AS TableName, COUNT(*) AS Total FROM `tournament`
UNION ALL
SELECT 'registration' AS TableName, COUNT(*) AS Total FROM `registration`
UNION ALL
SELECT 'match' AS TableName, COUNT(*) AS Total FROM `match`
UNION ALL
SELECT 'booking' AS TableName, COUNT(*) AS Total FROM `booking`;
