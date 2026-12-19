
from flask import Flask, render_template, request, redirect, url_for, flash, abort
from db import get_connection
from contextlib import contextmanager
import mysql.connector
import os

app = Flask(__name__)
app.secret_key = os.getenv("FLASK_SECRET_KEY", os.urandom(32))

# These names match the actual SportsHubDB schema.
TABLES = {
    "Sport": "Sports",
    "Team": "Teams",
    "Player": "Players",
    "Coach": "Coaches",
    "Facility": "Facilities",
    "Tournament": "Tournaments",
    "Registration": "Registrations",
    "Match": "Matches",
    "Booking": "Bookings",
}


@contextmanager
def database():
    conn = get_connection()
    cur = conn.cursor(dictionary=True)

    try:
        yield cur
        conn.commit()
    except Exception:
        conn.rollback()
        raise
    finally:
        cur.close()
        conn.close()


def ident(name):
    # Only identifiers obtained from our fixed allowlist / DB metadata are used.
    return "`" + name.replace("`", "``") + "`"


def procedure_rows(cur, procedure_name, parameters):
    # Execute a stored procedure and collect its returned records.
    cur.callproc(procedure_name, parameters)

    rows = []

    for result in cur.stored_results():
        rows.extend(result.fetchall())
        result.close()

    return rows


def fetch_matching_records(cur, table, keys, key_values):
    # Fetch original table records using the primary keys returned
    # by the stored procedures.

    if not key_values:
        return []

    conditions = []

    for _ in key_values:
        condition = " AND ".join(
            ident(key) + "=%s" for key in keys
        )
        conditions.append("(" + condition + ")")

    where_clause = " OR ".join(conditions)

    parameters = tuple(
        value
        for key_tuple in key_values
        for value in key_tuple
    )

    sql = (
        "SELECT * FROM " + ident(table)
        + " WHERE " + where_clause
        + " ORDER BY "
        + ", ".join(ident(key) for key in keys)
    )

    cur.execute(sql, parameters)

    return cur.fetchall()


def metadata(cur, table):
    cur.execute("SHOW FULL COLUMNS FROM " + ident(table))
    fields = cur.fetchall()

    cur.execute(
        """
        SELECT COLUMN_NAME, REFERENCED_TABLE_NAME, REFERENCED_COLUMN_NAME
        FROM information_schema.KEY_COLUMN_USAGE
        WHERE TABLE_SCHEMA = DATABASE()
          AND TABLE_NAME = %s
          AND REFERENCED_TABLE_NAME IS NOT NULL
        """,
        (table,),
    )

    refs = {r["COLUMN_NAME"]: r for r in cur.fetchall()}

    for field in fields:
        name = field["Field"]
        typ = field["Type"].lower()
        extra = (field.get("Extra") or "").lower()

        field["auto_increment"] = "auto_increment" in extra
        field["options"] = None

        field["input"] = (
            "date" if typ == "date"
            else "time" if typ.startswith("time")
            else "number" if typ.startswith(
                ("int", "decimal", "bigint", "smallint", "tinyint")
            )
            else "email" if name.lower() == "email"
            else "text"
        )

        field["maxlen"] = (
            int(typ.split("(", 1)[1].split(")", 1)[0])
            if typ.startswith("varchar(") else None
        )

        if name in refs:
            ref = refs[name]
            target = ref["REFERENCED_TABLE_NAME"]
            key = ref["REFERENCED_COLUMN_NAME"]

            cur.execute(
                "SELECT * FROM " + ident(target)
                + " ORDER BY " + ident(key)
            )

            options = []

            for row in cur.fetchall():
                label_field = next(
                    (
                        candidate for candidate in (
                            "SportName",
                            "TeamName",
                            "PlayerName",
                            "CoachName",
                            "FacilityName",
                            "TournamentName",
                            "Name",
                        )
                        if candidate in row
                    ),
                    None,
                )

                label = row[label_field] if label_field else row[key]

                options.append(
                    (str(row[key]), f'{row[key]} — {label}')
                )

            field["options"] = options

        elif table == "Booking" and name == "Status":
            field["options"] = [
                (v, v) for v in ("Pending", "Approved", "Cancelled")
            ]

        elif table == "Player" and name == "Gender":
            field["options"] = [
                (v, v) for v in ("Male", "Female", "Other")
            ]

    return fields


@app.route("/")
def home():
    with database() as cur:
        counts = {}

        for table in TABLES:
            cur.execute(
                "SELECT COUNT(*) AS total FROM " + ident(table)
            )
            counts[table] = cur.fetchone()["total"]

    return render_template("index.html", counts=counts)


@app.route("/teams")
def teams():
    return redirect(url_for("module", table="Team"))


@app.route("/module/<table>", methods=["GET", "POST"])
def module(table):
    if table not in TABLES:
        abort(404)

    search = request.args.get("search", "").strip()
    edit = None

    try:
        with database() as cur:
            fields = metadata(cur, table)

            names = [f["Field"] for f in fields]
            keys = [f["Field"] for f in fields if f["Key"] == "PRI"]

            insert_fields = [
                f for f in fields if not f["auto_increment"]
            ]

            insert_names = [f["Field"] for f in insert_fields]
            nonkeys = [n for n in names if n not in keys]

            where = " AND ".join(
                ident(k) + "=%s" for k in keys
            )

            # ==========================================
            # ADD, UPDATE AND DELETE
            # ==========================================

            if request.method == "POST":
                action = request.form.get("action")

                old = tuple(
                    request.form.get("old_" + key, "")
                    for key in keys
                )

                # DELETE RECORD
                if action == "delete":
                    cur.execute(
                        "DELETE FROM " + ident(table) + " WHERE " + where,
                        old,
                    )

                # ADD OR UPDATE RECORD
                elif action in ("add", "update"):

                    active_fields = (
                        insert_fields if action == "add"
                        else [f for f in fields if f["Field"] not in keys]
                    )

                    values = {
                        f["Field"]: (
                            request.form.get(f["Field"], "").strip() or None
                        )
                        for f in active_fields
                    }

                    # Check required fields.
                    for field in active_fields:
                        if (
                            field["Null"] == "NO"
                            and values[field["Field"]] is None
                        ):
                            raise ValueError(
                                field["Field"] + " is required."
                            )

                    # ==================================
                    # ADD RECORD
                    # ==================================

                    if action == "add":

                        # Tournament uses its management procedure.
                        if table == "Tournament":
                            cur.callproc(
                                "sp_AddTournament",
                                (
                                    values["TournamentName"],
                                    values["SportID"],
                                    values["StartDate"],
                                    values["EndDate"],
                                    values["Fee"],
                                )
                            )

                        # Other tables currently use direct SQL.
                        else:
                            cur.execute(
                                "INSERT INTO " + ident(table)
                                + " (" + ", ".join(
                                    ident(n) for n in insert_names
                                ) + ")"
                                + " VALUES (" + ", ".join(
                                    ["%s"] * len(insert_names)
                                ) + ")",
                                tuple(values[n] for n in insert_names),
                            )

                    # ==================================
                    # UPDATE RECORD
                    # ==================================

                    else:

                        # Tournament uses its management procedure.
                        if table == "Tournament":
                            cur.callproc(
                                "sp_UpdateTournament",
                                (
                                    old[0],
                                    values["TournamentName"],
                                    values["SportID"],
                                    values["StartDate"],
                                    values["EndDate"],
                                    values["Fee"],
                                )
                            )

                        # Other tables currently use direct SQL.
                        else:
                            cur.execute(
                                "UPDATE " + ident(table) + " SET "
                                + ", ".join(
                                    ident(n) + "=%s" for n in nonkeys
                                )
                                + " WHERE " + where,
                                tuple(values[n] for n in nonkeys) + old,
                            )

                else:
                    abort(400)

                flash("Operation completed.", "success")

                return redirect(
                    url_for("module", table=table)
                )

            # ==========================================
            # EDIT RECORD
            # ==========================================

            if request.args.get("edit") == "1":
                cur.execute(
                    "SELECT * FROM " + ident(table)
                    + " WHERE " + where,
                    tuple(
                        request.args.get(key, "")
                        for key in keys
                    ),
                )

                edit = cur.fetchone()

            # ==========================================
            # SEARCH AND FILTER RECORDS
            # ==========================================

            if table == "Sport" and search:

                # 1. Filter Sports by SportName.
                filtered = procedure_rows(
                    cur,
                    "sp_FilterSports",
                    (search,),
                )

                key_values = [
                    (row["SportID"],)
                    for row in filtered
                ]

                rows = fetch_matching_records(
                    cur, table, keys, key_values
                )

            elif table == "Team" and search:

                # 2. Filter Teams by SportID.
                sport_id = int(search)

                filtered = procedure_rows(
                    cur,
                    "sp_FilterTeamsBySport",
                    (sport_id,),
                )

                key_values = [
                    (row["TeamID"],)
                    for row in filtered
                ]

                rows = fetch_matching_records(
                    cur, table, keys, key_values
                )

            elif table == "Coach" and search:

                # 3. Filter Coaches by TeamID.
                team_id = int(search)

                filtered = procedure_rows(
                    cur,
                    "sp_FilterCoachesByTeam",
                    (team_id,),
                )

                key_values = [
                    (row["CoachID"],)
                    for row in filtered
                ]

                rows = fetch_matching_records(
                    cur, table, keys, key_values
                )

            elif table == "Player" and search:

                # 4. Filter Players by TeamID.
                team_id = int(search)

                filtered = procedure_rows(
                    cur,
                    "sp_FilterPlayersByTeam",
                    (team_id,),
                )

                key_values = [
                    (row["PlayerID"],)
                    for row in filtered
                ]

                rows = fetch_matching_records(
                    cur, table, keys, key_values
                )

            elif table == "Facility" and search:

                # 5. Filter Facilities by FacilityType.
                filtered_by_type = procedure_rows(
                    cur,
                    "sp_FilterFacilitiesByType",
                    (search,),
                )

                # 6. Filter Facilities by Location.
                filtered_by_location = procedure_rows(
                    cur,
                    "sp_FilterFacilitiesByLocation",
                    (search,),
                )

                # Combine both results without duplicate facilities.
                facility_ids = list(dict.fromkeys(
                    [
                        row["FacilityID"]
                        for row in filtered_by_type
                    ]
                    +
                    [
                        row["FacilityID"]
                        for row in filtered_by_location
                    ]
                ))

                key_values = [
                    (facility_id,)
                    for facility_id in facility_ids
                ]

                rows = fetch_matching_records(
                    cur, table, keys, key_values
                )

            elif table == "Tournament" and search:

                # 7. Filter Tournaments by SportID.
                sport_id = int(search)

                filtered = procedure_rows(
                    cur,
                    "sp_FilterTournamentsBySport",
                    (sport_id,),
                )

                key_values = [
                    (row["TournamentID"],)
                    for row in filtered
                ]

                rows = fetch_matching_records(
                    cur, table, keys, key_values
                )

            elif table == "Registration" and search:

                # 8. Filter Registrations by TournamentID.
                tournament_id = int(search)

                filtered = procedure_rows(
                    cur,
                    "sp_FilterRegistrationsByTournament",
                    (tournament_id,),
                )

                key_values = [
                    (
                        row["TeamID"],
                        row["TournamentID"],
                    )
                    for row in filtered
                ]

                rows = fetch_matching_records(
                    cur, table, keys, key_values
                )

            elif table == "Match" and search:

                # 9. Filter Matches by TournamentID.
                tournament_id = int(search)

                filtered = procedure_rows(
                    cur,
                    "sp_FilterMatchesByTournament",
                    (tournament_id,),
                )

                key_values = [
                    (row["MatchID"],)
                    for row in filtered
                ]

                rows = fetch_matching_records(
                    cur, table, keys, key_values
                )

            elif table == "Booking" and search:

                # 10. Filter Bookings by Status.
                filtered = procedure_rows(
                    cur,
                    "sp_FilterBookingsByStatus",
                    (search,),
                )

                key_values = [
                    (row["BookingID"],)
                    for row in filtered
                ]

                rows = fetch_matching_records(
                    cur, table, keys, key_values
                )

            else:

                # Show all records when search is empty.
                sql = (
                    "SELECT * FROM " + ident(table)
                    + " ORDER BY "
                    + ", ".join(ident(k) for k in keys)
                )

                cur.execute(sql)
                rows = cur.fetchall()

            print("MODULE:", table)
            print("SEARCH VALUE:", search)
            print("ROWS FETCHED:", len(rows), rows)

        return render_template(
            "index.html",
            table=table,
            fields=fields,
            keys=keys,
            rows=rows,
            edit=edit,
            search=search,
        )

    except (mysql.connector.Error, ValueError) as error:
        flash(str(error), "error")

        if request.method == "POST":
            return redirect(url_for("module", table=table))

        return render_template("index.html"), 500


# ==========================================
# REPORTS
# ==========================================

REPORTS = {
    "Total players in each team": """
        SELECT Team.TeamID, Team.TeamName, Sport.SportName,
               COUNT(Player.PlayerID) AS TotalPlayers
        FROM Team
        INNER JOIN Sport ON Team.SportID = Sport.SportID
        LEFT JOIN Player ON Team.TeamID = Player.TeamID
        GROUP BY Team.TeamID, Team.TeamName, Sport.SportName
        ORDER BY Team.TeamID
    """,

    "Team registrations in each tournament": """
        SELECT Tournament.TournamentName, Team.TeamName, Sport.SportName,
               Registration.RegistrationDate
        FROM Registration
        INNER JOIN Team ON Registration.TeamID = Team.TeamID
        INNER JOIN Tournament
            ON Registration.TournamentID = Tournament.TournamentID
        INNER JOIN Sport
            ON Tournament.SportID = Sport.SportID
        ORDER BY Tournament.TournamentID, Team.TeamID
    """,

    "Tournament match schedule and results": """
        SELECT Tournament.TournamentName, M.MatchID,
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
        ORDER BY M.MatchDate
    """,

    "Facility booking details": """
        SELECT Facility.FacilityName, Facility.Location, Team.TeamName,
               Booking.BookingDate, Booking.StartTime,
               Booking.EndTime, Booking.Status
        FROM Booking
        INNER JOIN Facility
            ON Booking.FacilityID = Facility.FacilityID
        INNER JOIN Team
            ON Booking.TeamID = Team.TeamID
        ORDER BY Booking.BookingDate
    """,

    "Booking summary by status": """
        SELECT Status, COUNT(BookingID) AS TotalBookings
        FROM Booking
        GROUP BY Status
        ORDER BY Status
    """,

    "Total teams in each sport": """
        SELECT Sport.SportID, Sport.SportName,
               COUNT(Team.TeamID) AS TotalTeams
        FROM Sport
        LEFT JOIN Team
            ON Sport.SportID = Team.SportID
        GROUP BY Sport.SportID, Sport.SportName
        ORDER BY Sport.SportID
    """,
}


@app.route("/reports")
def reports():
    name = request.args.get("name")

    rows = None
    columns = []

    if name in REPORTS:
        with database() as cur:
            cur.execute(REPORTS[name])
            columns = cur.column_names
            rows = cur.fetchall()

    return render_template(
        "index.html",
        reports=REPORTS,
        report=name,
        results=rows,
        columns=columns,
    )


@app.context_processor
def navigation():
    return {"modules": TABLES}


if __name__ == "__main__":
    app.run(
        host="127.0.0.1",
        port=5000,
        debug=False,
    )
