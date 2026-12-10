-- Use a disposable copy of the starter and a fresh sales_lab.db.
-- Run each numbered block separately. Check results before block 4.

-- 1. Attach
PRAGMA foreign_keys = ON;
ATTACH DATABASE 'sales_lab.db' AS sales;
PRAGMA database_list;

-- 2. Recreate and copy
BEGIN;

CREATE TABLE sales.clubs (
    club_id TEXT PRIMARY KEY,
    club_name TEXT NOT NULL UNIQUE,
    city TEXT NOT NULL,
    country TEXT NOT NULL,
    founded_year INTEGER NOT NULL CHECK (founded_year BETWEEN 1850 AND 2026),
    membership_count INTEGER NOT NULL CHECK (membership_count >= 0),
    annual_budget_m REAL NOT NULL CHECK (annual_budget_m > 0),
    club_tier TEXT NOT NULL CHECK (club_tier IN ('Elite','Premier','Challenger','Development'))
);
INSERT INTO sales.clubs SELECT * FROM main.clubs;

CREATE TABLE sales.stadiums (
    stadium_id TEXT PRIMARY KEY,
    stadium_name TEXT NOT NULL UNIQUE,
    city TEXT NOT NULL,
    country TEXT NOT NULL,
    capacity INTEGER NOT NULL CHECK (capacity BETWEEN 10000 AND 90000),
    opened_year INTEGER NOT NULL CHECK (opened_year BETWEEN 1850 AND 2026),
    stadium_category TEXT NOT NULL CHECK (stadium_category IN ('Community','Regional','Major','Flagship'))
);
INSERT INTO sales.stadiums SELECT * FROM main.stadiums;

CREATE TABLE sales.matches (
    match_id TEXT PRIMARY KEY,
    club_id TEXT NOT NULL,
    stadium_id TEXT NOT NULL,
    opponent TEXT NOT NULL,
    competition TEXT NOT NULL CHECK (competition IN ('League','Cup','European','Friendly')),
    season TEXT NOT NULL,
    match_date TEXT NOT NULL,
    kickoff_time TEXT NOT NULL,
    home_away TEXT NOT NULL CHECK (home_away IN ('Home','Away')),
    attendance INTEGER CHECK (attendance IS NULL OR attendance >= 0),
    weather TEXT CHECK (weather IN ('Clear','Cloudy','Rain','Wind','Cold','Hot')),
    temperature_c INTEGER CHECK (temperature_c BETWEEN -10 AND 42),
    result TEXT NOT NULL CHECK (result IN ('Win','Draw','Loss')),
    goals_for INTEGER NOT NULL CHECK (goals_for >= 0),
    goals_against INTEGER NOT NULL CHECK (goals_against >= 0),
    FOREIGN KEY (club_id) REFERENCES clubs (club_id),
    FOREIGN KEY (stadium_id) REFERENCES stadiums (stadium_id)
);
INSERT INTO sales.matches SELECT * FROM main.matches;
CREATE INDEX sales.idx_matches_club_id ON matches (club_id);
CREATE INDEX sales.idx_matches_competition ON matches (competition);
CREATE INDEX sales.idx_matches_match_date ON matches (match_date);
CREATE INDEX sales.idx_matches_stadium_id ON matches (stadium_id);

CREATE TABLE sales.ticket_sales (
    sale_id TEXT PRIMARY KEY,
    match_id TEXT NOT NULL,
    sale_date TEXT NOT NULL,
    ticket_category TEXT NOT NULL CHECK (ticket_category IN ('Standard','Premium','VIP','Family')),
    sales_channel TEXT NOT NULL CHECK (sales_channel IN ('Web','App','Box Office','Partner')),
    fan_segment TEXT NOT NULL CHECK (fan_segment IN ('Member','Occasional','Tourist','Corporate','Family')),
    quantity INTEGER NOT NULL CHECK (quantity > 0),
    unit_price REAL NOT NULL CHECK (unit_price > 0),
    discount_pct REAL NOT NULL CHECK (discount_pct >= 0 AND discount_pct <= 50),
    revenue REAL NOT NULL CHECK (revenue >= 0),
    payment_method TEXT NOT NULL CHECK (payment_method IN ('Card','Mobile Wallet','Bank Transfer','Cash')),
    promo_code TEXT,
    FOREIGN KEY (match_id) REFERENCES matches (match_id)
);
INSERT INTO sales.ticket_sales SELECT * FROM main.ticket_sales;
CREATE INDEX sales.idx_ticket_sales_channel ON ticket_sales (sales_channel);
CREATE INDEX sales.idx_ticket_sales_match_id ON ticket_sales (match_id);

CREATE TABLE sales.merchandise_sales (
    merch_sale_id TEXT PRIMARY KEY,
    match_id TEXT NOT NULL,
    sale_date TEXT NOT NULL,
    product_category TEXT NOT NULL CHECK (product_category IN ('Shirts','Scarves','Caps','Souvenirs','Training Wear')),
    units_sold INTEGER NOT NULL CHECK (units_sold >= 0),
    unit_price REAL NOT NULL CHECK (unit_price > 0),
    revenue REAL NOT NULL CHECK (revenue >= 0),
    sales_channel TEXT NOT NULL CHECK (sales_channel IN ('Stadium Shop','Online','App','Partner Kiosk')),
    FOREIGN KEY (match_id) REFERENCES matches (match_id)
);
INSERT INTO sales.merchandise_sales SELECT * FROM main.merchandise_sales;
CREATE INDEX sales.idx_merchandise_sales_match_id ON merchandise_sales (match_id);

-- 3. Check counts and foreign keys
SELECT 'ticket_sales' AS table_name,
       (SELECT COUNT(*) FROM main.ticket_sales) AS source_rows,
       (SELECT COUNT(*) FROM sales.ticket_sales) AS destination_rows
UNION ALL
SELECT 'merchandise_sales',
       (SELECT COUNT(*) FROM main.merchandise_sales),
       (SELECT COUNT(*) FROM sales.merchandise_sales);

PRAGMA sales.foreign_key_check;

-- 4. Finish the move
DROP TABLE main.ticket_sales;
DROP TABLE main.merchandise_sales;
COMMIT;

SELECT name FROM main.sqlite_schema WHERE type = 'table' ORDER BY name;
SELECT name FROM sales.sqlite_schema WHERE type = 'table' ORDER BY name;

-- 5. Query the moved tables
SELECT m.opponent, SUM(t.revenue) AS ticket_revenue
FROM sales.ticket_sales AS t
JOIN sales.matches AS m ON m.match_id = t.match_id
GROUP BY m.opponent
ORDER BY ticket_revenue DESC;
