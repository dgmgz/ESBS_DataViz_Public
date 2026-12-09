-- Session 6: Databases & SQL Fundamentals
-- Database: ESBS_Sports_S06_Starter.db
-- Tool: DB Browser for SQLite


-- 1. Your first SQL query

SELECT *
FROM matches;


-- 2. Select only the columns you need

SELECT
    match_date,
    opponent,
    attendance
FROM matches;


-- 3. Find unique competition names

SELECT DISTINCT
    competition
FROM matches;


-- 4. Rename output labels with aliases

SELECT
    opponent AS rival,
    attendance AS spectators
FROM matches
LIMIT 10;


-- 5. Calculate a value while retrieving rows

SELECT
    sale_id,
    quantity,
    unit_price,
    discount_pct,
    quantity * unit_price * (1 - discount_pct / 100.0) AS calculated_revenue,
    revenue
FROM ticket_sales
LIMIT 10;


-- 6. Preview a small number of rows

SELECT *
FROM matches
LIMIT 10;


-- Predict SQLite storage classes before running this example.
SELECT typeof(42), typeof(42.0), typeof('42'),
       typeof(TRUE), typeof(X'3432'), typeof(NULL);

-- Compare all matches with those that have known attendance.
SELECT COUNT(*) AS all_matches,
       COUNT(attendance) AS known_attendance
FROM matches;

-- Debugging challenge A:
-- Run this, read the error, then fix it.

SELEC *
FROM matches;


-- Debugging challenge B:
-- Run this, read the error or unexpected output, then fix it.

SELECT
    match_date
    opponent,
    attendance
FROM matches;


-- Debugging challenge C:
-- Run this, read the error, then fix it.

SELECT
    match_day,
    opponent
FROM matches;
