USE SportsHubDB;

-- ==========================================
-- 1. TEAM DETAILS VIEW
-- ==========================================

CREATE VIEW vw_TeamDetails AS
SELECT
    Team.TeamID,
    Team.TeamName,
    Sport.SportName
FROM Team
INNER JOIN Sport
    ON Team.SportID = Sport.SportID;


-- ==========================================
-- 2. PLAYER RECORDS VIEW
-- ==========================================

CREATE VIEW vw_PlayerRecords AS
SELECT
    Player.PlayerID,
    Player.PlayerName,
    Player.DOB,
    Player.Gender,
    Player.Phone,
    Player.Email,
    Team.TeamName,
    Sport.SportName
FROM Player
INNER JOIN Team
    ON Player.TeamID = Team.TeamID
INNER JOIN Sport
    ON Team.SportID = Sport.SportID;


-- ==========================================
-- 3. TOURNAMENT DETAILS VIEW
-- ==========================================

CREATE VIEW vw_TournamentDetails AS
SELECT
    Tournament.TournamentID,
    Tournament.TournamentName,
    Sport.SportName,
    Tournament.StartDate,
    Tournament.EndDate,
    Tournament.Fee
FROM Tournament
INNER JOIN Sport
    ON Tournament.SportID = Sport.SportID;


-- ==========================================
-- 4. BOOKING DETAILS VIEW
-- ==========================================

CREATE VIEW vw_BookingDetails AS
SELECT
    Booking.BookingID,
    Facility.FacilityName,
    Team.TeamName,
    Booking.BookingDate,
    Booking.StartTime,
    Booking.EndTime,
    Booking.Status
FROM Booking
INNER JOIN Facility
    ON Booking.FacilityID = Facility.FacilityID
INNER JOIN Team
    ON Booking.TeamID = Team.TeamID;


-- ==========================================
-- 5. MATCH DETAILS VIEW
-- ==========================================

CREATE VIEW vw_MatchDetails AS
SELECT
    `Match`.MatchID,
    Tournament.TournamentName,
    Facility.FacilityName,
    Team1.TeamName AS Team1,
    Team2.TeamName AS Team2,
    `Match`.MatchDate,
    Winner.TeamName AS Winner
FROM `Match`
INNER JOIN Tournament
    ON `Match`.TournamentID = Tournament.TournamentID
INNER JOIN Facility
    ON `Match`.FacilityID = Facility.FacilityID
INNER JOIN Team AS Team1
    ON `Match`.Team1ID = Team1.TeamID
INNER JOIN Team AS Team2
    ON `Match`.Team2ID = Team2.TeamID
LEFT JOIN Team AS Winner
    ON `Match`.WinnerTeamID = Winner.TeamID;
