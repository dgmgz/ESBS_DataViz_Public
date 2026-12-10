# Session 6 SQLite Starter Database

Use `ESBS_Sports_S06_Starter.db` for Session 6.

This is a real SQLite database for DB Browser for SQLite. It is intentionally small enough for beginners to inspect manually before writing SQL.

## Files

- `ESBS_Sports_S06_Starter.db` - student practice database for Session 6
- `ESBS_Sports_S06_Starter_Data_Dictionary.md` - student-facing table and field guide
- `session-06-demo-queries.sql` - verified starter queries and intentionally broken debugging prompts

## Open In DB Browser For SQLite

1. Open DB Browser for SQLite.
2. Choose **Open Database**.
3. Select `ESBS_Sports_S06_Starter.db`.
4. Use **Database Structure** to see the tables.
5. Use **Browse Data** to inspect records.
6. Use **Execute SQL** for the Session 6 queries.

## Starter Row Counts

| Table | Rows | Grain |
|---|---:|---|
| `clubs` | 8 | One club |
| `stadiums` | 8 | One stadium |
| `matches` | 32 | One match for one club |
| `ticket_sales` | 350 | One ticket sales transaction / sales record |
| `campaigns` | 57 | One marketing campaign for a match |
| `merchandise_sales` | 91 | One merchandise category sales record for a match / day |

## Relationships

```mermaid
erDiagram
    clubs ||--o{ matches : club_id
    stadiums ||--o{ matches : stadium_id
    matches ||--o{ ticket_sales : match_id
    matches ||--o{ campaigns : match_id
    matches ||--o{ merchandise_sales : match_id
```

## SQLite Notes

Session 6 uses SQLite because it is low-friction for complete beginners.

- Table names are plain: `matches`, not `dbo.matches`.
- SQLite row limiting uses `LIMIT`, for example `SELECT * FROM matches LIMIT 10;`.
- Later SQL Server / Azure SQL syntax may differ. SQL Server often uses `TOP` or `OFFSET / FETCH` for row limiting.
- SQLite stores dates as text in `YYYY-MM-DD` format in this teaching database.
- Boolean-style values are normally represented differently across database systems; this starter model avoids a dedicated boolean field.

## Regenerate And Validate

From the repository root:

```bash
python3 scripts/generate-sqlite-course-databases.py
python3 scripts/validate-sqlite-course-databases.py
```

The generator uses a fixed random seed, so the databases are deterministic.
