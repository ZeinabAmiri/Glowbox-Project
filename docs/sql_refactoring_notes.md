# SQL refactoring: from Word/PDF to query files

## Original file provenance
The submitted `SQL.docx` contained:
1. Conversion rate query.
2. Average amount spent query.
3. Joined user, campaign, device and activity-date export.

`SQL.pdf` repeated the same SQL text. Neither belongs in a professional code-first repository.

## Corrections
- **Conversion flag:** original `CASE WHEN total_spent IS NOT NULL THEN 1` identifies records with non-null aggregates, not necessarily purchases. New SQL uses `spent > 0`.
- **Grain:** original detailed export groups by user, date, and device, creating more rows than users. The experiment denominators must count **unique assigned users**. Conversion and average-spend queries now aggregate activity to users first.
- **Outer joins:** retain assigned users who did not buy, including them as zero spend.
- **Date/device output:** clearly marked *descriptive export*; not suitable for experiment denominator.
- **Reserved identifier:** `"group"` is consistently quoted for a PostgreSQL-compatible syntax.
- **Column names:** consistent aliases such as `variant`, `conversion_rate_pct`, and `average_spend_per_assigned_user`.
- **Business interpretation:** distinguishes statistically significant conversion movement from non-significant spend movement.

## Validation
The original derived CSV has 49,082 rows and 48,943 distinct `test_group,user_id` pairs. Deduplicating before rates reproduces 955/24,343 and 1,139/24,600 purchasers.

The SQL scripts are written for the original expected tables. Without those original database tables, they have not been run end-to-end on the source database. The separate `analysis/reproduce_summary.py` validates aggregate results against the submitted joined CSV.
