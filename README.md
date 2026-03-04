# BookMyShow Database Assignment

## Problem Statement

BookMyShow is a ticketing platform where users can book tickets for movie shows in different theatres.

For a given theatre, the application shows the next 7 dates. When a user selects a date, the system should list all shows running in that theatre on that date, along with their show timings.

This assignment is split into two parts:

- **P1** – Design the database schema:
  - Identify entities and their attributes.
  - Define table structures and relationships.
  - Write SQL `CREATE TABLE` statements.
  - Insert a few sample records.
  - Ensure the design satisfies **1NF, 2NF, 3NF and BCNF**.

- **P2** – Write a query to list all shows on a given date at a given theatre along with their show timings.

---

## Entities and Attributes (P1)

The following entities were identified from the problem description:

1. **Theatre**
   - `theatre_id` (PK)
   - `theatre_name`
   - `city`
   - `address`

2. **Screen**
   - `screen_id` (PK)
   - `theatre_id` (FK → `Theatre.theatre_id`)
   - `screen_name`
   - `total_seats`

3. **Movie**
   - `movie_id` (PK)
   - `movie_name`
   - `language`
   - `duration_minutes`
   - `certificate`

4. **Shows**
   - `show_id` (PK)
   - `movie_id` (FK → `Movie.movie_id`)
   - `screen_id` (FK → `Screen.screen_id`)
   - `show_date`
   - `show_time`

These tables are enough to model “which movie is playing on which screen at what date/time in a theatre”.

---

## Normalization Justification

- **1NF**
  - All attributes are atomic (no repeating groups or arrays).
  - Each table has a primary key.

- **2NF**
  - All tables use a single-column primary key, so there is no partial dependency on a composite key.

- **3NF**
  - Non-key attributes depend only on the primary key of their table:
    - In `Theatre`, `theatre_name`, `city`, and `address` depend only on `theatre_id`.
    - In `Screen`, `screen_name` and `total_seats` depend only on `screen_id`.
    - In `Movie`, `movie_name`, `language`, `duration_minutes`, and `certificate` depend only on `movie_id`.
    - In `Shows`, `show_date` and `show_time` depend only on `show_id`. Movie and screen details are not stored redundantly here, they are referenced through FKs.

- **BCNF**
  - For every table, every non-trivial functional dependency has a candidate key on the left-hand side.
  - There are no additional determinants apart from the primary keys, so the schema is in BCNF.

---

## Files in This Repository

- `schema.sql`
  - Contains all the `CREATE TABLE` statements for:
    - `Theatre`
    - `Screen`
    - `Movie`
    - `Shows`

- `data.sql`
  - Contains sample `INSERT` statements to populate the tables with example data.

- `queries.sql`
  - Contains the SQL query that answers **P2** (all shows on a given date at a given theatre with timings).

- `README.md`
  - Problem description, data model explanation, normalization notes, and how to run the SQL scripts.

---

## How to Run

1. **Create the schema**

   Run the DDL script to create all tables:

   ```sql
   SOURCE schema.sql;
   ```

2. **Insert sample data**

   Populate the tables with sample records:

   ```sql
   SOURCE data.sql;
   ```

3. **Run the query for P2**

   The core query (also present in `queries.sql`) is:

   ```sql
   SELECT
       m.movie_name,
       m.language,
       s.show_date,
       s.show_time,
       sc.screen_name
   FROM Shows s
   JOIN Movie m ON s.movie_id = m.movie_id
   JOIN Screen sc ON s.screen_id = sc.screen_id
   JOIN Theatre t ON sc.theatre_id = t.theatre_id
   WHERE
       t.theatre_id = 1         -- given theatre
       AND s.show_date = '2023-05-25'  -- given date
   ORDER BY m.movie_name, s.show_time;
   ```

   - Replace `t.theatre_id` with the desired theatre ID.
   - Replace `s.show_date` with the desired date.

---

## Mapping to Assignment Requirements

- **P1**
  - Entities, attributes, and table structures are documented in the _Entities and Attributes_ section.
  - `schema.sql` contains the `CREATE TABLE` statements.
  - `data.sql` contains sample `INSERT` statements.
  - Normalization to 1NF, 2NF, 3NF, and BCNF is explained in the _Normalization Justification_ section.

- **P2**
  - The required query is implemented in `queries.sql` and documented in the _How to Run_ section above.

