
USE SportsHubDB;

-- ==========================================
-- 1. SPORT DATA
-- ==========================================

INSERT INTO Sport (SportID, SportName)
VALUES
(1, 'Cricket'),
(2, 'Football'),
(3, 'Basketball');


-- ==========================================
-- 2. TEAM DATA
-- ==========================================

INSERT INTO Team (TeamID, TeamName, SportID)
VALUES
(1, 'Lahore Lions', 1),
(2, 'Karachi Kings', 1),
(3, 'Lahore United', 2),
(4, 'Islamabad FC', 2),
(5, 'Lahore Tigers', 3),
(6, 'Karachi Hoopers', 3);


-- ==========================================
-- 3. COACH DATA
-- ==========================================

INSERT INTO Coach
(CoachID, CoachName, Phone, Specialization, TeamID)
VALUES
(1, 'Ali Ahmed', '03001234567', 'Batting', 1),
(2, 'Usman Khan', '03011234567', 'Bowling', 2),
(3, 'Bilal Shah', '03021234567', 'Defence', 3),
(4, 'Zain Abbas', '03031234567', 'Attack', 4),
(5, 'Hammad Raza', '03041234567', 'Shooting', 5);


-- ==========================================
-- 4. PLAYER DATA
-- ==========================================

INSERT INTO Player
(PlayerID, PlayerName, DOB, Gender, Phone, Email, TeamID)
VALUES
(1, 'Ahsan Raza', '2004-05-12', 'Male', '03101234567', 'ahsan@example.com', 1),
(2, 'Bilal Ahmed', '2005-02-18', 'Male', '03111234567', 'bilal@example.com', 1),
(3, 'Hamza Ali', '2004-11-22', 'Male', '03121234567', 'hamza@example.com', 2),
(4, 'Saad Khan', '2005-07-09', 'Male', '03131234567', 'saad@example.com', 3),
(5, 'Zain Malik', '2005-01-30', 'Male', '03141234567', 'zain@example.com', 5);


-- ==========================================
-- 5. FACILITY DATA
-- ==========================================

INSERT INTO Facility
(FacilityID, FacilityName, FacilityType, Capacity, Location)
VALUES
(1, 'Gaddafi Sports Ground', 'Cricket Ground', 15000, 'Lahore'),
(2, 'National Football Ground', 'Football Ground', 10000, 'Lahore'),
(3, 'City Basketball Arena', 'Basketball Court', 5000, 'Lahore'),
(4, 'Islamabad Sports Complex', 'Multipurpose', 8000, 'Islamabad'),
(5, 'Karachi Sports Arena', 'Indoor Court', 6000, 'Karachi');


-- ==========================================
-- 6. TOURNAMENT DATA
-- ==========================================

INSERT INTO Tournament
(TournamentID, TournamentName, SportID, StartDate, EndDate, Fee)
VALUES
(1, 'National Cricket Cup', 1, '2027-01-10', '2027-01-20', 5000.00),
(2, 'Football Championship', 2, '2027-02-05', '2027-02-15', 4000.00),
(3, 'Basketball League', 3, '2027-03-01', '2027-03-10', 3000.00);


-- ==========================================
-- 7. REGISTRATION DATA
-- ==========================================

INSERT INTO Registration
(TeamID, TournamentID, RegistrationDate)
VALUES
(1, 1, '2027-01-02'),
(2, 1, '2027-01-03'),
(3, 2, '2027-01-25'),
(4, 2, '2027-01-26'),
(5, 3, '2027-02-20'),
(6, 3, '2027-02-21');


-- ==========================================
-- 8. MATCH DATA
-- ==========================================

INSERT INTO `Match`
(MatchID, TournamentID, FacilityID, Team1ID, Team2ID, MatchDate, WinnerTeamID)
VALUES
(1, 1, 1, 1, 2, '2027-01-12', 1),
(2, 1, 1, 2, 1, '2027-01-15', 2),
(3, 2, 2, 3, 4, '2027-02-07', 3),
(4, 2, 2, 4, 3, '2027-02-10', 4),
(5, 3, 3, 5, 6, '2027-03-05', 5);


-- ==========================================
-- 9. BOOKING DATA
-- ==========================================

INSERT INTO Booking
(BookingID, FacilityID, TeamID, BookingDate, StartTime, EndTime, Status)
VALUES
(1, 1, 1, '2027-01-05', '09:00:00', '11:00:00', 'Approved'),
(2, 2, 3, '2027-01-28', '10:00:00', '12:00:00', 'Pending'),
(3, 3, 5, '2027-02-25', '14:00:00', '16:00:00', 'Approved'),
(4, 4, 4, '2027-02-01', '09:00:00', '10:30:00', 'Cancelled'),
(5, 5, 6, '2027-02-26', '15:00:00', '17:00:00', 'Approved');

