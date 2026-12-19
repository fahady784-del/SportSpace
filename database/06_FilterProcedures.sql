
USE SportsHubDB;

-- Remove previous versions

DROP PROCEDURE IF EXISTS sp_FilterSports;
DROP PROCEDURE IF EXISTS sp_FilterTeamsBySport;
DROP PROCEDURE IF EXISTS sp_FilterCoachesByTeam;
DROP PROCEDURE IF EXISTS sp_FilterPlayersByTeam;
DROP PROCEDURE IF EXISTS sp_FilterFacilitiesByType;
DROP PROCEDURE IF EXISTS sp_FilterFacilitiesByLocation;
DROP PROCEDURE IF EXISTS sp_FilterTournamentsBySport;
DROP PROCEDURE IF EXISTS sp_FilterRegistrationsByTournament;
DROP PROCEDURE IF EXISTS sp_FilterMatchesByTournament;
DROP PROCEDURE IF EXISTS sp_FilterBookingsByStatus;

DELIMITER //

-- 1. FILTER SPORTS BY NAME

CREATE PROCEDURE sp_FilterSports(
    IN p_SportName VARCHAR(50)
)
BEGIN
    SELECT *
    FROM Sport
    WHERE SportName LIKE CONCAT('%', p_SportName, '%');
END //

-- 2. FILTER TEAMS BY SPORT

CREATE PROCEDURE sp_FilterTeamsBySport(
    IN p_SportID INT
)
BEGIN
    SELECT
        Team.TeamID,
        Team.TeamName,
        Sport.SportName
    FROM Team
    INNER JOIN Sport
        ON Team.SportID = Sport.SportID
    WHERE Team.SportID = p_SportID;
END //

-- 3. FILTER COACHES BY TEAM

CREATE PROCEDURE sp_FilterCoachesByTeam(
    IN p_TeamID INT
)
BEGIN
    SELECT
        Coach.CoachID,
        Coach.CoachName,
        Coach.Phone,
        Coach.Specialization,
        Team.TeamName
    FROM Coach
    INNER JOIN Team
        ON Coach.TeamID = Team.TeamID
    WHERE Coach.TeamID = p_TeamID;
END //

-- 4. FILTER PLAYERS BY TEAM

CREATE PROCEDURE sp_FilterPlayersByTeam(
    IN p_TeamID INT
)
BEGIN
    SELECT
        Player.PlayerID,
        Player.PlayerName,
        Player.DOB,
        Player.Gender,
        Player.Phone,
        Player.Email,
        Team.TeamName
    FROM Player
    INNER JOIN Team
        ON Player.TeamID = Team.TeamID
    WHERE Player.TeamID = p_TeamID;
END //

-- 5. FILTER FACILITIES BY TYPE

CREATE PROCEDURE sp_FilterFacilitiesByType(
    IN p_FacilityType VARCHAR(50)
)
BEGIN
    SELECT *
    FROM Facility
    WHERE FacilityType = p_FacilityType;
END //

-- 6. FILTER FACILITIES BY LOCATION

CREATE PROCEDURE sp_FilterFacilitiesByLocation(
    IN p_Location VARCHAR(100)
)
BEGIN
    SELECT *
    FROM Facility
    WHERE Location = p_Location;
END //

-- 7. FILTER TOURNAMENTS BY SPORT

CREATE PROCEDURE sp_FilterTournamentsBySport(
    IN p_SportID INT
)
BEGIN
    SELECT
        Tournament.TournamentID,
        Tournament.TournamentName,
        Sport.SportName,
        Tournament.StartDate,
        Tournament.EndDate,
        Tournament.Fee
    FROM Tournament
    INNER JOIN Sport
        ON Tournament.SportID = Sport.SportID
    WHERE Tournament.SportID = p_SportID;
END //

-- 8. FILTER REGISTRATIONS BY TOURNAMENT

CREATE PROCEDURE sp_FilterRegistrationsByTournament(
    IN p_TournamentID INT
)
BEGIN
    SELECT
        Registration.TeamID,
        Team.TeamName,
        Registration.TournamentID,
        Tournament.TournamentName,
        Registration.RegistrationDate
    FROM Registration
    INNER JOIN Team
        ON Registration.TeamID = Team.TeamID
    INNER JOIN Tournament
        ON Registration.TournamentID = Tournament.TournamentID
    WHERE Registration.TournamentID = p_TournamentID;
END //

-- 9. FILTER MATCHES BY TOURNAMENT

CREATE PROCEDURE sp_FilterMatchesByTournament(
    IN p_TournamentID INT
)
BEGIN
    SELECT
        M.MatchID,
        Tournament.TournamentName,
        Facility.FacilityName,
        Team1.TeamName AS Team1Name,
        Team2.TeamName AS Team2Name,
        M.MatchDate,
        Winner.TeamName AS WinnerName
    FROM `Match` AS M
    INNER JOIN Tournament
        ON M.TournamentID = Tournament.TournamentID
    INNER JOIN Facility
        ON M.FacilityID = Facility.FacilityID
    INNER JOIN Team AS Team1
        ON M.Team1ID = Team1.TeamID
    INNER JOIN Team AS Team2
        ON M.Team2ID = Team2.TeamID
    LEFT JOIN Team AS Winner
        ON M.WinnerTeamID = Winner.TeamID
    WHERE M.TournamentID = p_TournamentID;
END //

-- 10. FILTER BOOKINGS BY STATUS

DROP PROCEDURE IF EXISTS sp_FilterBookingsByStatus;

CREATE PROCEDURE sp_FilterBookingsByStatus(
    IN p_Status VARCHAR(20)
)
BEGIN
    SELECT
        B.BookingID,
        B.FacilityID,
        B.TeamID,
        B.BookingDate,
        B.StartTime,
        B.EndTime,
        B.Status
    FROM Booking B
    WHERE B.Status = p_Status;
END //

