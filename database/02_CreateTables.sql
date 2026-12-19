USE SportsHubDB;


-- 1. SPORT TABLE

CREATE TABLE Sport (
    SportID INT AUTO_INCREMENT,
    SportName VARCHAR(50) NOT NULL,

    PRIMARY KEY (SportID),
    CONSTRAINT uq_sport_name UNIQUE (SportName),
    CONSTRAINT chk_sport_name_not_empty CHECK (TRIM(SportName) <> '')
);


-- 2. TEAM TABLE

CREATE TABLE Team (
    TeamID INT AUTO_INCREMENT,
    TeamName VARCHAR(100) NOT NULL,
    SportID INT NOT NULL,

    PRIMARY KEY (TeamID),
    CONSTRAINT uq_team_name UNIQUE (TeamName),
    CONSTRAINT chk_team_name_not_empty CHECK (TRIM(TeamName) <> ''),

    CONSTRAINT fk_team_sport
        FOREIGN KEY (SportID)
        REFERENCES Sport(SportID)
);


-- 3. COACH TABLE

CREATE TABLE Coach (
    CoachID INT AUTO_INCREMENT,
    CoachName VARCHAR(100) NOT NULL,
    Phone VARCHAR(20) NOT NULL,
    Specialization VARCHAR(50) NOT NULL,
    TeamID INT NOT NULL,


    PRIMARY KEY (CoachID),
    CONSTRAINT uq_coach_phone UNIQUE (Phone),
    CONSTRAINT chk_coach_name_not_empty CHECK (TRIM(CoachName) <> ''),
    CONSTRAINT chk_coach_spec_not_empty CHECK (TRIM(Specialization) <> ''),

    CONSTRAINT fk_coach_team
        FOREIGN KEY (TeamID)
        REFERENCES Team(TeamID)
);


-- 4. PLAYER TABLE

CREATE TABLE Player (
    PlayerID INT AUTO_INCREMENT,
    PlayerName VARCHAR(100) NOT NULL,
    DOB DATE NOT NULL,
    Gender VARCHAR(15) NOT NULL,
    Phone VARCHAR(20) NOT NULL,
    Email VARCHAR(120) NOT NULL,
    TeamID INT NOT NULL,

    PRIMARY KEY (PlayerID),
    CONSTRAINT uq_player_email UNIQUE (Email),
    CONSTRAINT uq_player_phone UNIQUE (Phone),
    CONSTRAINT chk_player_name_not_empty CHECK (TRIM(PlayerName) <> ''),
    CONSTRAINT chk_player_phone_not_empty CHECK (TRIM(Phone) <> ''),
    CONSTRAINT chk_player_email_format CHECK (Email LIKE '%_@__%.__%'),
    CONSTRAINT chk_player_gender CHECK (Gender IN ('Male', 'Female', 'Other')),

    CONSTRAINT fk_player_team
        FOREIGN KEY (TeamID)
        REFERENCES Team(TeamID)
);


-- 5. FACILITY TABLE

CREATE TABLE Facility (
    FacilityID INT AUTO_INCREMENT,
    FacilityName VARCHAR(100) NOT NULL,
    FacilityType VARCHAR(50) NOT NULL,
    Capacity INT NOT NULL,
    Location VARCHAR(100) NOT NULL,

    PRIMARY KEY (FacilityID),
    CONSTRAINT uq_facility_name_loc UNIQUE (FacilityName, Location),
    CONSTRAINT chk_facility_name_not_empty CHECK (TRIM(FacilityName) <> ''),
    CONSTRAINT chk_facility_capacity CHECK (Capacity > 0)
);


-- 6. TOURNAMENT TABLE

CREATE TABLE Tournament (
    TournamentID INT AUTO_INCREMENT,
    TournamentName VARCHAR(100) NOT NULL,
    SportID INT NOT NULL,
    StartDate DATE NOT NULL,
    EndDate DATE NOT NULL,
    Fee DECIMAL(10,2) NOT NULL,

    PRIMARY KEY (TournamentID),
    CONSTRAINT uq_tournament_name_date UNIQUE (TournamentName, StartDate),
    CONSTRAINT chk_tournament_name_not_empty CHECK (TRIM(TournamentName) <> ''),
    CONSTRAINT chk_tournament_fee CHECK (Fee >= 0),
    CONSTRAINT chk_tournament_dates CHECK (EndDate >= StartDate),

    CONSTRAINT fk_tournament_sport
        FOREIGN KEY (SportID)
        REFERENCES Sport(SportID)
);


-- 7. REGISTRATION TABLE

CREATE TABLE Registration (
    TeamID INT NOT NULL,
    TournamentID INT NOT NULL,
    RegistrationDate DATE NOT NULL,

    PRIMARY KEY (TeamID, TournamentID),

    CONSTRAINT fk_registration_team
        FOREIGN KEY (TeamID)
        REFERENCES Team(TeamID),

    CONSTRAINT fk_registration_tournament
        FOREIGN KEY (TournamentID)
        REFERENCES Tournament(TournamentID)
);


-- 8. MATCH TABLE

CREATE TABLE `Match` (
    MatchID INT AUTO_INCREMENT,
    TournamentID INT NOT NULL,
    FacilityID INT NOT NULL,
    Team1ID INT NOT NULL,
    Team2ID INT NOT NULL,
    MatchDate DATE NOT NULL,
    WinnerTeamID INT,

    PRIMARY KEY (MatchID),
    CONSTRAINT uq_match_schedule UNIQUE (TournamentID, Team1ID, Team2ID, MatchDate),

    CONSTRAINT fk_match_tournament
        FOREIGN KEY (TournamentID)
        REFERENCES Tournament(TournamentID),

    CONSTRAINT fk_match_facility
        FOREIGN KEY (FacilityID)
        REFERENCES Facility(FacilityID),

    CONSTRAINT fk_match_team1_registration
        FOREIGN KEY (Team1ID, TournamentID)
        REFERENCES Registration(TeamID, TournamentID),

    CONSTRAINT fk_match_team2_registration
        FOREIGN KEY (Team2ID, TournamentID)
        REFERENCES Registration(TeamID, TournamentID),

    CONSTRAINT fk_match_winner_registration
        FOREIGN KEY (WinnerTeamID, TournamentID)
        REFERENCES Registration(TeamID, TournamentID),

    CONSTRAINT chk_match_different_teams
        CHECK (Team1ID <> Team2ID),

    CONSTRAINT chk_match_valid_winner
        CHECK (
            WinnerTeamID IS NULL
            OR WinnerTeamID IN (Team1ID, Team2ID)
        )
);


-- 9. BOOKING TABLE

CREATE TABLE Booking (
    BookingID INT AUTO_INCREMENT,
    FacilityID INT NOT NULL,
    TeamID INT NOT NULL,
    BookingDate DATE NOT NULL,
    StartTime TIME NOT NULL,
    EndTime TIME NOT NULL,
    Status VARCHAR(20) NOT NULL,

    PRIMARY KEY (BookingID),
    CONSTRAINT uq_booking_slot UNIQUE (FacilityID, BookingDate, StartTime),

    CONSTRAINT fk_booking_facility
        FOREIGN KEY (FacilityID)
        REFERENCES Facility(FacilityID),

    CONSTRAINT fk_booking_team
        FOREIGN KEY (TeamID)
        REFERENCES Team(TeamID),

    CONSTRAINT chk_booking_time
        CHECK (EndTime > StartTime),

    CONSTRAINT chk_booking_status
        CHECK (
            Status IN ('Pending', 'Approved', 'Cancelled')
        )
);
