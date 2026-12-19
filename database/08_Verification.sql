USE SportsHubDB;

SHOW TABLES;


USE SportsHubDB;

-- Verify all database views

SHOW FULL TABLES
WHERE Table_type = 'VIEW';

USE SportsHubDB;

SHOW PROCEDURE STATUS
WHERE Db = 'SportsHubDB';

SHOW PROCEDURE STATUS
WHERE Db = 'sportshubdb';

USE SportsHubDB;

CALL sp_GetAllPlayers();

USE SportsHubDB;

SELECT ROUTINE_NAME
FROM INFORMATION_SCHEMA.ROUTINES
WHERE ROUTINE_SCHEMA = DATABASE()
AND ROUTINE_TYPE = 'PROCEDURE'
ORDER BY ROUTINE_NAME;


SELECT *
FROM Player
WHERE Email = 'test.player@sportshub.local';

USE SportsHubDB;

SELECT *
FROM Player
WHERE Email = 'test.player@sportshub.local';


USE SportsHubDB;

CALL sp_GetAllTeams();

CALL sp_GetAllCoaches();
CALL sp_GetAllFacilities();
CALL sp_GetAllTournaments();
CALL sp_GetAllRegistrations();
CALL sp_GetAllMatches();
CALL sp_GetAllBookings();
CALL sp_GetAllSports();


CALL sp_FilterSports('Cricket');
CALL sp_FilterTeamsBySport(1);
CALL sp_FilterCoachesByTeam(1);
CALL sp_FilterPlayersByTeam(1);
CALL sp_FilterFacilitiesByType('Cricket Ground');
CALL sp_FilterFacilitiesByLocation('Lahore');
CALL sp_FilterTournamentsBySport(1);
CALL sp_FilterRegistrationsByTournament(1);
CALL sp_FilterMatchesByTournament(1);
CALL sp_FilterBookingsByStatus('Approved');



-- =====================================================
-- CRUD OPERATION VERIFICATION
-- Testing Player Add, Update and Delete
-- =====================================================

USE SportsHubDB;

-- STEP 1: ADD TEST PLAYER

CALL sp_AddPlayer(
    'Test Player',
    '2004-06-15',
    'Male',
    '03009998877',
    'test.player@sportshub.local',
    1
);

-- VERIFY ADD

SELECT *
FROM Player
WHERE Email = 'test.player@sportshub.local';


-- STEP 2: UPDATE TEST PLAYER

UPDATE Player
SET PlayerName = 'Updated Test Player'
WHERE Email = 'test.player@sportshub.local';

-- VERIFY UPDATE

SELECT *
FROM Player
WHERE Email = 'test.player@sportshub.local';


-- STEP 3: DELETE TEST PLAYER

DELETE FROM Player
WHERE Email = 'test.player@sportshub.local';

-- VERIFY DELETE

SELECT *
FROM Player
WHERE Email = 'test.player@sportshub.local';

-- Expected: Empty result set.


-- =====================================================
-- END OF CRUD VERIFICATION
-- =====================================================

SELECT * FROM Sport;
SELECT * FROM Team;
SELECT * FROM Player;
SELECT * FROM Coach;
SELECT * FROM Facility;
SELECT * FROM Tournament;
SELECT * FROM Registration;
SELECT * FROM `Match`;
SELECT * FROM Booking;


SELECT * FROM vw_TeamDetails;
SELECT * FROM vw_PlayerRecords;
SELECT * FROM vw_TournamentDetails;
SELECT * FROM vw_BookingDetails;
SELECT * FROM vw_MatchDetails;
