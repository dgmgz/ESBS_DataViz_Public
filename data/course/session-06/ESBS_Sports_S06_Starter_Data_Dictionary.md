# ESBS Sports S06 Starter Data Dictionary

This guide describes the Session 6 SQLite starter database.

Use it while exploring the database in DB Browser for SQLite. It explains what each table stores, what one row means and what each field represents.

## `clubs`

What it contains: club and market context.

One row represents: one club.

Primary key: `club_id`

| Field | Meaning | Example | Broad type |
|---|---|---|---|
| `club_id` | Unique club identifier | `C001` | Text |
| `club_name` | Club name | `Northside FC` | Text |
| `city` | Club city | `Manchester` | Text |
| `country` | Club country | `England` | Text |
| `founded_year` | Year the club was founded | `1908` | Integer |
| `membership_count` | Approximate member count | `64000` | Integer |
| `annual_budget_m` | Annual budget in millions | `118.5` | Decimal |
| `club_tier` | Broad commercial tier | `Elite` | Text |

## `stadiums`

What it contains: venue details.

One row represents: one stadium.

Primary key: `stadium_id`

| Field | Meaning | Example | Broad type |
|---|---|---|---|
| `stadium_id` | Unique stadium identifier | `ST001` | Text |
| `stadium_name` | Stadium name | `Northside Arena` | Text |
| `city` | Stadium city | `Manchester` | Text |
| `country` | Stadium country | `England` | Text |
| `capacity` | Maximum attendance capacity | `62000` | Integer |
| `opened_year` | Year the stadium opened | `2004` | Integer |
| `stadium_category` | Venue size/category label | `Flagship` | Text |

## `matches`

What it contains: fixture-level match information.

One row represents: one match for one club.

Primary key: `match_id`

Foreign keys: `club_id`, `stadium_id`

| Field | Meaning | Example | Broad type |
|---|---|---|---|
| `match_id` | Unique match identifier | `M0001` | Text |
| `club_id` | Club linked to the match | `C001` | Text |
| `stadium_id` | Stadium linked to the match | `ST004` | Text |
| `opponent` | Opponent club name | `Riverside United` | Text |
| `competition` | Competition name | `League` | Text |
| `season` | Season label | `2025-26` | Text |
| `match_date` | Match date | `2025-08-11` | Date |
| `kickoff_time` | Kickoff time | `15:00` | Time |
| `home_away` | Whether the club was home or away | `Away` | Text |
| `attendance` | Reported attendance, if known | `24131` | Integer |
| `weather` | Weather category | `Hot` | Text |
| `temperature_c` | Temperature in Celsius | `32` | Integer |
| `result` | Match result from the club perspective | `Win` | Text |
| `goals_for` | Goals scored by the club | `2` | Integer |
| `goals_against` | Goals conceded by the club | `0` | Integer |

## `ticket_sales`

What it contains: ticket sales records.

One row represents: one ticket sales transaction / sales record for a match.

Primary key: `sale_id`

Foreign key: `match_id`

| Field | Meaning | Example | Broad type |
|---|---|---|---|
| `sale_id` | Unique ticket sales row identifier | `TS000001` | Text |
| `match_id` | Match linked to the sale | `M0001` | Text |
| `sale_date` | Date the sale was recorded | `2025-07-16` | Date |
| `ticket_category` | Ticket category | `Premium` | Text |
| `sales_channel` | Sales channel | `App` | Text |
| `fan_segment` | Broad customer segment | `Member` | Text |
| `quantity` | Number of tickets in the record | `375` | Integer |
| `unit_price` | Price per ticket before discount | `48.52` | Decimal |
| `discount_pct` | Discount percentage applied | `0.0` | Decimal |
| `revenue` | Revenue after discount | `18195.0` | Decimal |
| `payment_method` | Payment method | `Card` | Text |
| `promo_code` | Promo code if used | `FAMILY15` | Text or NULL |

## `campaigns`

What it contains: marketing campaigns connected to matches.

One row represents: one campaign for one match.

Primary key: `campaign_id`

Foreign key: `match_id`

| Field | Meaning | Example | Broad type |
|---|---|---|---|
| `campaign_id` | Unique campaign identifier | `CP000001` | Text |
| `match_id` | Match linked to the campaign | `M0001` | Text |
| `campaign_name` | Campaign label | `League Social Push 001` | Text |
| `channel` | Campaign channel | `Social` | Text |
| `start_date` | Campaign start date | `2025-07-14` | Date |
| `end_date` | Campaign end date | `2025-08-06` | Date |
| `spend` | Campaign spend | `5340.25` | Decimal |
| `impressions` | Number of times campaign was shown | `642315` | Integer or NULL |
| `clicks` | Number of clicks | `18432` | Integer or NULL |
| `conversions` | Number of recorded conversions | `1684` | Integer or NULL |
| `target_segment` | Intended audience segment | `Member` | Text |

## `merchandise_sales`

What it contains: merchandise sales by match, product category and channel.

One row represents: one product category sales record for a match / day.

Primary key: `merch_sale_id`

Foreign key: `match_id`

| Field | Meaning | Example | Broad type |
|---|---|---|---|
| `merch_sale_id` | Unique merchandise sales row identifier | `MS000001` | Text |
| `match_id` | Match linked to the merchandise sale | `M0001` | Text |
| `sale_date` | Sale date | `2025-08-11` | Date |
| `product_category` | Product category | `Scarves` | Text |
| `units_sold` | Units sold | `213` | Integer |
| `unit_price` | Price per unit | `18.2` | Decimal |
| `revenue` | Merchandise revenue | `3876.6` | Decimal |
| `sales_channel` | Sales channel | `Stadium Shop` | Text |

## Important Beginner Notes

- A database is not one table. This database contains six related tables.
- `matches` and `ticket_sales` have different grain.
- `matches.match_id` is a primary key in `matches`.
- `ticket_sales.match_id`, `campaigns.match_id` and `merchandise_sales.match_id` are foreign keys that connect back to `matches`.
- Some values are intentionally `NULL`, meaning the value is not currently known.
