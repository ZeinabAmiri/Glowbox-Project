# Data dictionary and provenance

Only aggregated metrics are committed. The source joined export contained user identifiers, demographic fields, dates, and purchase amounts; raw user-level files are **deliberately excluded** from the public portfolio.

- `experiment_summary.csv`: one record per experiment group, with user counts, unique purchaser counts, conversion rates, aggregate spend and average spend per assigned user.
- `statistical_results.csv`: original or independently validated inferential results. **Conversion CI is expressed in percentage points; average-spend CI in USD per user**.

To reproduce from the original local CSV (not committed):
```bash
python analysis/reproduce_summary.py --input "CSV query_results with ADV 2 j-d & dt.csv"
```

The CSV used to validate results has the columns `user_id,country,gender,user_device,test_group,converted,total_spent,join_dt,dated`. Rows represent user/device/day combinations; `user_id` may repeat. The script collapses by `(test_group,user_id)` first.

The original coursework report used a different-looking display precision (for example 3.92% and 4.63%) but agrees with these calculated values.
