USE SportsHubDB;

-- 1. TOTAL PLAYERS IN EACH TEAM

SELECT
    Team.TeamID,
    Team.TeamName,
    Sport.SportName,
    COUNT(Player.PlayerID) AS TotalPlayers
FROM Team
INNER JOIN Sport
    ON Team.SportID = Sport.SportID
LEFT JOIN Player
    ON Team.TeamID = Player.TeamID
GROUP BY
    Team.TeamID,
    Team.TeamName,
    Sport.SportName
ORDER BY Team.TeamID;


-- 2. TEAM REGISTRATIONS IN EACH TOURNAMENT

SELECT
    Tournament.TournamentName,
    Team.TeamName,
    Sport.SportName,
    Registration.RegistrationDate
FROM Registration
INNER JOIN Team
    ON Registration.TeamID = Team.TeamID
INNER JOIN Tournament
    ON Registration.TournamentID = Tournament.TournamentID
INNER JOIN Sport
    ON Tournament.SportID = Sport.SportID
ORDER BY
    Tournament.TournamentID,
    Team.TeamID;


-- 3. TOURNAMENT MATCH SCHEDULE AND RESULTS

SELECT
    Tournament.TournamentName,
    M.MatchID,
    Team1.TeamName AS Team1,
    Team2.TeamName AS Team2,
    Facility.FacilityName,
    M.MatchDate,
    Winner.TeamName AS Winner
FROM `Match` AS M
INNER JOIN Tournament
    ON M.TournamentID = Tournament.TournamentID
INNER JOIN Team AS Team1
    ON M.Team1ID = Team1.TeamID
INNER JOIN Team AS Team2
    ON M.Team2ID = Team2.TeamID
INNER JOIN Facility
    ON M.FacilityID = Facility.FacilityID
LEFT JOIN Team AS Winner
    ON M.WinnerTeamID = Winner.TeamID
ORDER BY M.MatchDate;


-- 4. FACILITY BOOKING DETAILS

SELECT
    Facility.FacilityName,
    Facility.Location,
    Team.TeamName,
    Booking.BookingDate,
    Booking.StartTime,
    Booking.EndTime,
    Booking.Status
FROM Booking
INNER JOIN Facility
    ON Booking.FacilityID = Facility.FacilityID
INNER JOIN Team
    ON Booking.TeamID = Team.TeamID
ORDER BY Booking.BookingDate;


-- 5. BOOKING SUMMARY BY STATUS

SELECT
    Status,
    COUNT(BookingID) AS TotalBookings
FROM Booking
GROUP BY Status
ORDER BY Status;


-- 6. TOTAL TEAMS IN EACH SPORT

SELECT
    Sport.SportID,
    Sport.SportName,
    COUNT(Team.TeamID) AS TotalTeams
FROM Sport
LEFT JOIN Team
    ON Sport.SportID = Team.SportID
GROUP BY
    Sport.SportID,
    Sport.SportName
ORDER BY Sport.SportID;
