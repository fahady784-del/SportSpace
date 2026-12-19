USE SportsHubDB;

-- =====================================================
-- 1. PLAYER MANAGEMENT PROCEDURES
-- =====================================================

DROP PROCEDURE IF EXISTS sp_GetAllPlayers;
DROP PROCEDURE IF EXISTS sp_AddPlayer;
DROP PROCEDURE IF EXISTS sp_UpdatePlayer;
DROP PROCEDURE IF EXISTS sp_DeletePlayer;

DELIMITER //

CREATE PROCEDURE sp_GetAllPlayers()
BEGIN
    SELECT
        Player.PlayerID,
        Player.PlayerName,
        Player.DOB,
        Player.Gender,
        Player.Phone,
        Player.Email,
        Player.TeamID,
        Team.TeamName,
        Sport.SportName
    FROM Player
    INNER JOIN Team
        ON Player.TeamID = Team.TeamID
    INNER JOIN Sport
        ON Team.SportID = Sport.SportID
    ORDER BY Player.PlayerID;
END //

CREATE PROCEDURE sp_AddPlayer(
    IN p_PlayerName VARCHAR(100),
    IN p_DOB DATE,
    IN p_Gender VARCHAR(15),
    IN p_Phone VARCHAR(20),
    IN p_Email VARCHAR(120),
    IN p_TeamID INT
)
BEGIN
    IF p_DOB IS NULL OR p_DOB >= CURDATE() OR TIMESTAMPDIFF(YEAR, p_DOB, CURDATE()) < 10 THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Player must be at least 10 years old with a valid past date of birth.';
    ELSEIF p_Phone IS NULL OR TRIM(p_Phone) = '' THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Player phone number is required.';
    ELSEIF p_Email IS NULL OR TRIM(p_Email) = '' OR TRIM(p_Email) NOT LIKE '%_@__%.__%' THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'A valid player email address is required.';
    ELSEIF EXISTS (
        SELECT 1 FROM Player WHERE Email = TRIM(p_Email)
    ) THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'A player with this email already exists.';
    ELSEIF EXISTS (
        SELECT 1 FROM Player WHERE Phone = TRIM(p_Phone)
    ) THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'A player with this phone number already exists.';
    ELSE
        INSERT INTO Player (PlayerName, DOB, Gender, Phone, Email, TeamID)
        VALUES (TRIM(p_PlayerName), p_DOB, p_Gender, TRIM(p_Phone), TRIM(p_Email), p_TeamID);
    END IF;
END //

CREATE PROCEDURE sp_UpdatePlayer(
    IN p_PlayerID INT,
    IN p_PlayerName VARCHAR(100),
    IN p_DOB DATE,
    IN p_Gender VARCHAR(15),
    IN p_Phone VARCHAR(20),
    IN p_Email VARCHAR(120),
    IN p_TeamID INT
)
BEGIN
    IF p_DOB IS NULL OR p_DOB >= CURDATE() OR TIMESTAMPDIFF(YEAR, p_DOB, CURDATE()) < 10 THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Player must be at least 10 years old with a valid past date of birth.';
    ELSEIF p_Phone IS NULL OR TRIM(p_Phone) = '' THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Player phone number is required.';
    ELSEIF p_Email IS NULL OR TRIM(p_Email) = '' OR TRIM(p_Email) NOT LIKE '%_@__%.__%' THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'A valid player email address is required.';
    ELSEIF EXISTS (
        SELECT 1 FROM Player WHERE Email = TRIM(p_Email) AND PlayerID <> p_PlayerID
    ) THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Another player is already registered with this email.';
    ELSEIF EXISTS (
        SELECT 1 FROM Player WHERE Phone = TRIM(p_Phone) AND PlayerID <> p_PlayerID
    ) THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Another player is already registered with this phone number.';
    ELSE
        UPDATE Player
        SET
            PlayerName = TRIM(p_PlayerName),
            DOB = p_DOB,
            Gender = p_Gender,
            Phone = TRIM(p_Phone),
            Email = TRIM(p_Email),
            TeamID = p_TeamID
        WHERE PlayerID = p_PlayerID;
    END IF;
END //


CREATE PROCEDURE sp_DeletePlayer(
    IN p_PlayerID INT
)
BEGIN
    DELETE FROM Player
    WHERE PlayerID = p_PlayerID;
END //

DELIMITER ;

-- =====================================================
-- 2. COACH MANAGEMENT PROCEDURES
-- =====================================================

DROP PROCEDURE IF EXISTS sp_GetAllCoaches;
DROP PROCEDURE IF EXISTS sp_AddCoach;
DROP PROCEDURE IF EXISTS sp_UpdateCoach;
DROP PROCEDURE IF EXISTS sp_DeleteCoach;

DELIMITER //

CREATE PROCEDURE sp_GetAllCoaches()
BEGIN
    SELECT
        Coach.CoachID,
        Coach.CoachName,
        Coach.Phone,
        Coach.Specialization,
        Coach.TeamID,
        Team.TeamName
    FROM Coach
    INNER JOIN Team
        ON Coach.TeamID = Team.TeamID
    ORDER BY Coach.CoachID;
END //

CREATE PROCEDURE sp_AddCoach(
    IN p_CoachName VARCHAR(100),
    IN p_Phone VARCHAR(20),
    IN p_Specialization VARCHAR(50),
    IN p_TeamID INT
)
BEGIN
    IF p_Phone IS NULL OR TRIM(p_Phone) = '' THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Coach phone number is required.';
    ELSEIF EXISTS (
        SELECT 1 FROM Coach WHERE Phone = TRIM(p_Phone)
    ) THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'A coach with this phone number already exists.';
    ELSEIF EXISTS (
        SELECT 1 FROM Coach
        WHERE LOWER(TRIM(CoachName)) = LOWER(TRIM(p_CoachName))
          AND TeamID = p_TeamID
    ) THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'This coach is already assigned to the selected team.';
    ELSE
        INSERT INTO Coach (CoachName, Phone, Specialization, TeamID)
        VALUES (TRIM(p_CoachName), TRIM(p_Phone), TRIM(p_Specialization), p_TeamID);
    END IF;
END //

CREATE PROCEDURE sp_UpdateCoach(
    IN p_CoachID INT,
    IN p_CoachName VARCHAR(100),
    IN p_Phone VARCHAR(20),
    IN p_Specialization VARCHAR(50),
    IN p_TeamID INT
)
BEGIN
    IF p_Phone IS NULL OR TRIM(p_Phone) = '' THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Coach phone number is required.';
    ELSEIF EXISTS (
        SELECT 1 FROM Coach WHERE Phone = TRIM(p_Phone) AND CoachID <> p_CoachID
    ) THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Another coach is already registered with this phone number.';
    ELSEIF EXISTS (
        SELECT 1 FROM Coach
        WHERE LOWER(TRIM(CoachName)) = LOWER(TRIM(p_CoachName))
          AND TeamID = p_TeamID
          AND CoachID <> p_CoachID
    ) THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'This coach is already assigned to the selected team.';
    ELSE
        UPDATE Coach
        SET
            CoachName = TRIM(p_CoachName),
            Phone = TRIM(p_Phone),
            Specialization = TRIM(p_Specialization),
            TeamID = p_TeamID
        WHERE CoachID = p_CoachID;
    END IF;
END //


CREATE PROCEDURE sp_DeleteCoach(
    IN p_CoachID INT
)
BEGIN
    DELETE FROM Coach
    WHERE CoachID = p_CoachID;
END //

DELIMITER ;

-- =====================================================
-- 3. TEAM MANAGEMENT PROCEDURES
-- =====================================================

DROP PROCEDURE IF EXISTS sp_GetAllTeams;
DROP PROCEDURE IF EXISTS sp_AddTeam;
DROP PROCEDURE IF EXISTS sp_UpdateTeam;
DROP PROCEDURE IF EXISTS sp_DeleteTeam;

DELIMITER //

CREATE PROCEDURE sp_GetAllTeams()
BEGIN
    SELECT
        Team.TeamID,
        Team.TeamName,
        Team.SportID,
        Sport.SportName
    FROM Team
    INNER JOIN Sport
        ON Team.SportID = Sport.SportID
    ORDER BY Team.TeamID;
END //

CREATE PROCEDURE sp_AddTeam(
    IN p_TeamName VARCHAR(100),
    IN p_SportID INT
)
BEGIN
    IF EXISTS (
        SELECT 1 FROM Team WHERE LOWER(TRIM(TeamName)) = LOWER(TRIM(p_TeamName))
    ) THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'A team with this name already exists.';
    ELSE
        INSERT INTO Team (TeamName, SportID)
        VALUES (TRIM(p_TeamName), p_SportID);
    END IF;
END //

CREATE PROCEDURE sp_UpdateTeam(
    IN p_TeamID INT,
    IN p_TeamName VARCHAR(100),
    IN p_SportID INT
)
BEGIN
    IF EXISTS (
        SELECT 1 FROM Team
        WHERE LOWER(TRIM(TeamName)) = LOWER(TRIM(p_TeamName))
          AND TeamID <> p_TeamID
    ) THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Another team with this name already exists.';
    ELSE
        UPDATE Team
        SET
            TeamName = TRIM(p_TeamName),
            SportID = p_SportID
        WHERE TeamID = p_TeamID;
    END IF;
END //

CREATE PROCEDURE sp_DeleteTeam(
    IN p_TeamID INT
)
BEGIN
    DELETE FROM Team
    WHERE TeamID = p_TeamID;
END //

DELIMITER ;

-- =====================================================
-- 4. FACILITY MANAGEMENT PROCEDURES
-- =====================================================

DROP PROCEDURE IF EXISTS sp_GetAllFacilities;
DROP PROCEDURE IF EXISTS sp_AddFacility;
DROP PROCEDURE IF EXISTS sp_UpdateFacility;
DROP PROCEDURE IF EXISTS sp_DeleteFacility;

DELIMITER //

CREATE PROCEDURE sp_GetAllFacilities()
BEGIN
    SELECT
        FacilityID,
        FacilityName,
        FacilityType,
        Capacity,
        Location
    FROM Facility
    ORDER BY FacilityID;
END //

CREATE PROCEDURE sp_AddFacility(
    IN p_FacilityName VARCHAR(100),
    IN p_FacilityType VARCHAR(50),
    IN p_Capacity INT,
    IN p_Location VARCHAR(100)
)
BEGIN
    IF EXISTS (
        SELECT 1 FROM Facility
        WHERE LOWER(TRIM(FacilityName)) = LOWER(TRIM(p_FacilityName))
          AND LOWER(TRIM(Location)) = LOWER(TRIM(p_Location))
    ) THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'A facility with this name already exists at this location.';
    ELSE
        INSERT INTO Facility (FacilityName, FacilityType, Capacity, Location)
        VALUES (TRIM(p_FacilityName), TRIM(p_FacilityType), p_Capacity, TRIM(p_Location));
    END IF;
END //

CREATE PROCEDURE sp_UpdateFacility(
    IN p_FacilityID INT,
    IN p_FacilityName VARCHAR(100),
    IN p_FacilityType VARCHAR(50),
    IN p_Capacity INT,
    IN p_Location VARCHAR(100)
)
BEGIN
    IF EXISTS (
        SELECT 1 FROM Facility
        WHERE LOWER(TRIM(FacilityName)) = LOWER(TRIM(p_FacilityName))
          AND LOWER(TRIM(Location)) = LOWER(TRIM(p_Location))
          AND FacilityID <> p_FacilityID
    ) THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Another facility with this name already exists at this location.';
    ELSE
        UPDATE Facility
        SET
            FacilityName = TRIM(p_FacilityName),
            FacilityType = TRIM(p_FacilityType),
            Capacity = p_Capacity,
            Location = TRIM(p_Location)
        WHERE FacilityID = p_FacilityID;
    END IF;
END //

CREATE PROCEDURE sp_DeleteFacility(
    IN p_FacilityID INT
)
BEGIN
    DELETE FROM Facility
    WHERE FacilityID = p_FacilityID;
END //

DELIMITER ;


-- =====================================================
-- 5. TOURNAMENT MANAGEMENT PROCEDURES
-- =====================================================

DROP PROCEDURE IF EXISTS sp_GetAllTournaments;
DROP PROCEDURE IF EXISTS sp_AddTournament;
DROP PROCEDURE IF EXISTS sp_UpdateTournament;
DROP PROCEDURE IF EXISTS sp_DeleteTournament;

DELIMITER //

CREATE PROCEDURE sp_GetAllTournaments()
BEGIN
    SELECT
        Tournament.TournamentID,
        Tournament.TournamentName,
        Tournament.SportID,
        Sport.SportName,
        Tournament.StartDate,
        Tournament.EndDate,
        Tournament.Fee
    FROM Tournament
    INNER JOIN Sport
        ON Tournament.SportID = Sport.SportID
    ORDER BY Tournament.TournamentID;
END //

CREATE PROCEDURE sp_AddTournament(
    IN p_TournamentName VARCHAR(100),
    IN p_SportID INT,
    IN p_StartDate DATE,
    IN p_EndDate DATE,
    IN p_Fee DECIMAL(10,2)
)
BEGIN
    IF p_EndDate < p_StartDate THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Tournament end date cannot be earlier than start date.';

    ELSEIF p_EndDate <= CURDATE() THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Tournament end date cannot be earlier than current date.';

    ELSEIF EXISTS (
        SELECT 1
        FROM Tournament
        WHERE LOWER(TRIM(TournamentName)) = LOWER(TRIM(p_TournamentName))
          AND StartDate = p_StartDate
    ) THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'A tournament with this name and start date already exists.';

    ELSE
        INSERT INTO Tournament (
            TournamentName,
            SportID,
            StartDate,
            EndDate,
            Fee
        )
        VALUES (
            TRIM(p_TournamentName),
            p_SportID,
            p_StartDate,
            p_EndDate,
            p_Fee
        );
    END IF;
END //

CREATE PROCEDURE sp_UpdateTournament(
    IN p_TournamentID INT,
    IN p_TournamentName VARCHAR(100),
    IN p_SportID INT,
    IN p_StartDate DATE,
    IN p_EndDate DATE,
    IN p_Fee DECIMAL(10,2)
)
BEGIN
    IF p_EndDate < p_StartDate THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Tournament end date cannot be earlier than start date.';

    ELSEIF p_EndDate <= CURDATE() THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Tournament end date cannot be earlier than current date.';

    ELSEIF EXISTS (
        SELECT 1
        FROM Tournament
        WHERE LOWER(TRIM(TournamentName)) = LOWER(TRIM(p_TournamentName))
          AND StartDate = p_StartDate
          AND TournamentID <> p_TournamentID
    ) THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Another tournament with this name and start date already exists.';

    ELSE
        UPDATE Tournament
        SET
            TournamentName = TRIM(p_TournamentName),
            SportID = p_SportID,
            StartDate = p_StartDate,
            EndDate = p_EndDate,
            Fee = p_Fee
        WHERE TournamentID = p_TournamentID;
    END IF;
END //

CREATE PROCEDURE sp_DeleteTournament(
    IN p_TournamentID INT
)
BEGIN
    DELETE FROM Tournament
    WHERE TournamentID = p_TournamentID;
END //

DELIMITER ;



-- =====================================================
-- 6. REGISTRATION MANAGEMENT PROCEDURES
-- =====================================================

DROP PROCEDURE IF EXISTS sp_GetAllRegistrations;
DROP PROCEDURE IF EXISTS sp_AddRegistration;
DROP PROCEDURE IF EXISTS sp_UpdateRegistration;
DROP PROCEDURE IF EXISTS sp_DeleteRegistration;

DELIMITER //

CREATE PROCEDURE sp_GetAllRegistrations()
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
    ORDER BY Registration.TournamentID, Registration.TeamID;
END //


CREATE PROCEDURE sp_AddRegistration(
    IN p_TeamID INT,
    IN p_TournamentID INT,
    IN p_RegistrationDate DATE
)
BEGIN
    IF EXISTS (
        SELECT 1
        FROM Tournament
        WHERE TournamentID = p_TournamentID
          AND EndDate <= CURDATE()
    ) THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Cannot register for a tournament that has already ended.';

    ELSEIF EXISTS (
        SELECT 1
        FROM Registration
        WHERE TeamID = p_TeamID
          AND TournamentID = p_TournamentID
    ) THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'This team is already registered for the selected tournament.';

    ELSEIF NOT EXISTS (
        SELECT 1
        FROM Team T
        INNER JOIN Tournament TR
            ON T.SportID = TR.SportID
        WHERE T.TeamID = p_TeamID
          AND TR.TournamentID = p_TournamentID
    ) THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Team sport does not match the tournament sport.';

    ELSE
        INSERT INTO Registration (
            TeamID, TournamentID, RegistrationDate
        )
        VALUES (
            p_TeamID, p_TournamentID, p_RegistrationDate
        );
    END IF;
END //


CREATE PROCEDURE sp_UpdateRegistration(
    IN p_TeamID INT,
    IN p_TournamentID INT,
    IN p_RegistrationDate DATE
)
BEGIN
    IF EXISTS (
        SELECT 1
        FROM Tournament
        WHERE TournamentID = p_TournamentID
          AND EndDate <= CURDATE()
    ) THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Cannot update registration because the tournament has already ended.';

    ELSE
        UPDATE Registration
        SET RegistrationDate = p_RegistrationDate
        WHERE TeamID = p_TeamID
          AND TournamentID = p_TournamentID;
    END IF;
END //


CREATE PROCEDURE sp_DeleteRegistration(
    IN p_TeamID INT,
    IN p_TournamentID INT
)
BEGIN
    DELETE FROM Registration
    WHERE TeamID = p_TeamID
      AND TournamentID = p_TournamentID;
END //

DELIMITER ;

-- =====================================================
-- 7. MATCH MANAGEMENT PROCEDURES
-- =====================================================

DROP PROCEDURE IF EXISTS sp_GetAllMatches;
DROP PROCEDURE IF EXISTS sp_AddMatch;
DROP PROCEDURE IF EXISTS sp_UpdateMatch;
DROP PROCEDURE IF EXISTS sp_DeleteMatch;

DELIMITER //

CREATE PROCEDURE sp_GetAllMatches()
BEGIN
    SELECT
        M.MatchID,
        M.TournamentID,
        T.TournamentName,
        M.FacilityID,
        F.FacilityName,
        M.Team1ID,
        Team1.TeamName AS Team1Name,
        M.Team2ID,
        Team2.TeamName AS Team2Name,
        M.MatchDate,
        M.WinnerTeamID,
        Winner.TeamName AS WinnerName
    FROM `Match` AS M
    INNER JOIN Tournament AS T
        ON M.TournamentID = T.TournamentID
    INNER JOIN Facility AS F
        ON M.FacilityID = F.FacilityID
    INNER JOIN Team AS Team1
        ON M.Team1ID = Team1.TeamID
    INNER JOIN Team AS Team2
        ON M.Team2ID = Team2.TeamID
    LEFT JOIN Team AS Winner
        ON M.WinnerTeamID = Winner.TeamID
    ORDER BY M.MatchID;
END //

CREATE PROCEDURE sp_AddMatch(
    IN p_TournamentID INT,
    IN p_FacilityID INT,
    IN p_Team1ID INT,
    IN p_Team2ID INT,
    IN p_MatchDate DATE,
    IN p_WinnerTeamID INT
)
BEGIN
    IF p_Team1ID = p_Team2ID THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Team 1 and Team 2 cannot be the same team.';
    ELSEIF p_WinnerTeamID IS NOT NULL AND p_WinnerTeamID NOT IN (p_Team1ID, p_Team2ID) THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Winner team must be one of the competing teams.';
    ELSEIF EXISTS (
        SELECT 1 FROM `Match`
        WHERE TournamentID = p_TournamentID
          AND MatchDate = p_MatchDate
          AND ((Team1ID = p_Team1ID AND Team2ID = p_Team2ID)
            OR (Team1ID = p_Team2ID AND Team2ID = p_Team1ID))
    ) THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'This match fixture is already scheduled on the selected date.';
    ELSE
        INSERT INTO `Match` (TournamentID, FacilityID, Team1ID, Team2ID, MatchDate, WinnerTeamID)
        VALUES (p_TournamentID, p_FacilityID, p_Team1ID, p_Team2ID, p_MatchDate, p_WinnerTeamID);
    END IF;
END //

CREATE PROCEDURE sp_UpdateMatch(
    IN p_MatchID INT,
    IN p_TournamentID INT,
    IN p_FacilityID INT,
    IN p_Team1ID INT,
    IN p_Team2ID INT,
    IN p_MatchDate DATE,
    IN p_WinnerTeamID INT
)
BEGIN
    IF p_Team1ID = p_Team2ID THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Team 1 and Team 2 cannot be the same team.';
    ELSEIF p_WinnerTeamID IS NOT NULL AND p_WinnerTeamID NOT IN (p_Team1ID, p_Team2ID) THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Winner team must be one of the competing teams.';
    ELSEIF EXISTS (
        SELECT 1 FROM `Match`
        WHERE TournamentID = p_TournamentID
          AND MatchDate = p_MatchDate
          AND MatchID <> p_MatchID
          AND ((Team1ID = p_Team1ID AND Team2ID = p_Team2ID)
            OR (Team1ID = p_Team2ID AND Team2ID = p_Team1ID))
    ) THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'This match fixture is already scheduled on the selected date.';
    ELSE
        UPDATE `Match`
        SET
            TournamentID = p_TournamentID,
            FacilityID = p_FacilityID,
            Team1ID = p_Team1ID,
            Team2ID = p_Team2ID,
            MatchDate = p_MatchDate,
            WinnerTeamID = p_WinnerTeamID
        WHERE MatchID = p_MatchID;
    END IF;
END //

CREATE PROCEDURE sp_DeleteMatch(
    IN p_MatchID INT
)
BEGIN
    DELETE FROM `Match`
    WHERE MatchID = p_MatchID;
END //

DELIMITER ;

-- =====================================================
-- 8. BOOKING MANAGEMENT PROCEDURES
-- =====================================================

DROP PROCEDURE IF EXISTS sp_GetAllBookings;
DROP PROCEDURE IF EXISTS sp_AddBooking;
DROP PROCEDURE IF EXISTS sp_UpdateBooking;
DROP PROCEDURE IF EXISTS sp_DeleteBooking;

DELIMITER //

CREATE PROCEDURE sp_GetAllBookings()
BEGIN
    SELECT
        B.BookingID,
        B.FacilityID,
        F.FacilityName,
        B.TeamID,
        T.TeamName,
        B.BookingDate,
        B.StartTime,
        B.EndTime,
        B.Status
    FROM Booking AS B
    INNER JOIN Facility AS F
        ON B.FacilityID = F.FacilityID
    INNER JOIN Team AS T
        ON B.TeamID = T.TeamID
    ORDER BY B.BookingID;
END //

CREATE PROCEDURE sp_AddBooking(
    IN p_FacilityID INT,
    IN p_TeamID INT,
    IN p_BookingDate DATE,
    IN p_StartTime TIME,
    IN p_EndTime TIME,
    IN p_Status VARCHAR(20)
)
BEGIN
    IF p_EndTime <= p_StartTime THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Booking end time must be after start time.';
    ELSEIF p_Status <> 'Cancelled' AND EXISTS (
        SELECT 1 FROM Booking
        WHERE FacilityID = p_FacilityID
          AND BookingDate = p_BookingDate
          AND Status <> 'Cancelled'
          AND (p_StartTime < EndTime AND p_EndTime > StartTime)
    ) THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'This facility is already booked during the selected time slot.';
    ELSE
        INSERT INTO Booking (FacilityID, TeamID, BookingDate, StartTime, EndTime, Status)
        VALUES (p_FacilityID, p_TeamID, p_BookingDate, p_StartTime, p_EndTime, p_Status);
    END IF;
END //

CREATE PROCEDURE sp_UpdateBooking(
    IN p_BookingID INT,
    IN p_FacilityID INT,
    IN p_TeamID INT,
    IN p_BookingDate DATE,
    IN p_StartTime TIME,
    IN p_EndTime TIME,
    IN p_Status VARCHAR(20)
)
BEGIN
    IF p_EndTime <= p_StartTime THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Booking end time must be after start time.';
    ELSEIF p_Status <> 'Cancelled' AND EXISTS (
        SELECT 1 FROM Booking
        WHERE FacilityID = p_FacilityID
          AND BookingDate = p_BookingDate
          AND Status <> 'Cancelled'
          AND BookingID <> p_BookingID
          AND (p_StartTime < EndTime AND p_EndTime > StartTime)
    ) THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'This facility is already booked during the selected time slot.';
    ELSE
        UPDATE Booking
        SET
            FacilityID = p_FacilityID,
            TeamID = p_TeamID,
            BookingDate = p_BookingDate,
            StartTime = p_StartTime,
            EndTime = p_EndTime,
            Status = p_Status
        WHERE BookingID = p_BookingID;
    END IF;
END //

CREATE PROCEDURE sp_DeleteBooking(
    IN p_BookingID INT
)
BEGIN
    DELETE FROM Booking
    WHERE BookingID = p_BookingID;
END //

DELIMITER ;

-- =====================================================
-- 9. SPORT MANAGEMENT PROCEDURES
-- =====================================================

DROP PROCEDURE IF EXISTS sp_GetAllSports;
DROP PROCEDURE IF EXISTS sp_AddSport;
DROP PROCEDURE IF EXISTS sp_UpdateSport;
DROP PROCEDURE IF EXISTS sp_DeleteSport;

DELIMITER //

CREATE PROCEDURE sp_GetAllSports()
BEGIN
    SELECT
        SportID,
        SportName
    FROM Sport
    ORDER BY SportID;
END //

CREATE PROCEDURE sp_AddSport(
    IN p_SportName VARCHAR(50)
)
BEGIN
    IF EXISTS (
        SELECT 1 FROM Sport WHERE LOWER(TRIM(SportName)) = LOWER(TRIM(p_SportName))
    ) THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'This sport already exists.';
    ELSE
        INSERT INTO Sport (SportName)
        VALUES (TRIM(p_SportName));
    END IF;
END //

CREATE PROCEDURE sp_UpdateSport(
    IN p_SportID INT,
    IN p_SportName VARCHAR(50)
)
BEGIN
    IF EXISTS (
        SELECT 1 FROM Sport
        WHERE LOWER(TRIM(SportName)) = LOWER(TRIM(p_SportName))
          AND SportID <> p_SportID
    ) THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Another sport with this name already exists.';
    ELSE
        UPDATE Sport
        SET SportName = TRIM(p_SportName)
        WHERE SportID = p_SportID;
    END IF;
END //

CREATE PROCEDURE sp_DeleteSport(
    IN p_SportID INT
)
BEGIN
    DELETE FROM Sport
    WHERE SportID = p_SportID;
END //

DELIMITER ;
