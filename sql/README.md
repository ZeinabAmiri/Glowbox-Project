# SQL analysis

The original project stored three SQL queries in a Word document. These scripts convert that material into properly named, commented, version-controllable `.sql` files.

| Script | Purpose |
|---|---|
| [01_conversion_rate.sql](01_conversion_rate.sql) | Unique-user experiment conversion |
| [02_average_spend.sql](02_average_spend.sql) | Revenue per assigned user |
| [03_user_activity_export.sql](03_user_activity_export.sql) | Detailed device/date export, may contain multiple rows per user |
| [04_country_gender_segments.sql](04_country_gender_segments.sql) | Exploratory segment statistics |

**Expected raw schema:** `groups(uid, group, join_dt)`, `activity(uid, spent, device, dt)`, `users(id, country, gender)`.

**SQL dialect:** PostgreSQL style with double-quoted identifier `"group"`. Actual source database/permissions are not included. Queries are not executed against the source database here. [Refactoring notes](../docs/sql_refactoring_notes.md) explain what changed and why.

Avoid committing real user-level exports to a public portfolio.
