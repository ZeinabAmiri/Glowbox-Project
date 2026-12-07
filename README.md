# Glowbox | A/B Testing & Conversion Analytics

**Mobile advertising banner experiment · SQL · Statistical analysis · Business intelligence**

**Author:** Zeinab Askari Nejad Amiri  
**Context:** MasterSchool Data Analytics portfolio project · 2023

![Conversion rate and average spend dashboard](assets/figures/conversion_and_spend_dashboard.png)

## Business question

Did displaying a promotional banner on Glowbox's mobile website improve **purchase conversion** and/or **average spend per assigned user**?

A 13-day A/B experiment compared a control group (A) against treatment (B). This portfolio documents the analytical process from user-level SQL metrics and cohort exploration through statistical inference and a commercial recommendation.

## Executive results

| Metric | A — Control | B — Banner | B − A |
|---|---:|---:|---:|
| Assigned users | **24,343** | **24,600** | +257 |
| Purchasing users | **955** | **1,139** | +184 |
| Conversion rate | **3.923%** | **4.630%** | **+0.707 percentage points** |
| Average spend / assigned user | **$3.3745** | **$3.3909** | **+$0.0163** |

**Conversion:** two-proportion z-test p ≈ **0.000111**; 95% confidence interval for B − A: **+0.349 to +1.065 percentage points**, as recorded in the source workbook. This is an approximately **18.0% relative uplift**.

**Average spend:** reported p ≈ **0.94386**; 95% confidence interval for B − A: **−$0.439 to +$0.471**. There is **no statistically significant evidence** of a change in average spend per assigned user.

**Recommendation:** the banner merits continued or expanded testing for conversion improvement, while spend per user should be monitored separately. Validate random assignment, tracking and experiment quality before treating the association as a definitive causal effect.

![Conversion comparison](assets/figures/conversion_vs_spend.png)

## How the analysis works

1. **Define experiment populations** — A and B have 24,343 and 24,600 unique assigned users.
2. **Prepare SQL queries** — combine `groups`, `users` and `activity` tables. Aggregate events **per unique user** before computing group KPIs.
3. **Calculate metrics** — conversion is any positive-spend purchase; average spend includes **all assigned users, including non-purchasers**.
4. **Quantify uncertainty** — compare conversion proportions and per-user spend, report confidence intervals and p-values.
5. **Explore segments and time** — examine descriptive country, gender, device and date patterns; avoid causal claims from exploratory slices.
6. **Translate results into a decision** — separate improvement in purchaser likelihood from change in revenue per assigned user.

## Charts

| Conversion and spending | Uncertainty |
|---|---|
| ![Conversion and spend](assets/figures/conversion_vs_spend.png) | ![Conversion confidence interval](assets/figures/conversion_rate_confidence_interval.png) |
| ![Performance over time](assets/figures/conversion_and_spend_over_time.png) | ![Spend confidence interval](assets/figures/average_spend_confidence_interval.png) |

**Exploratory breakdowns:** [country](assets/figures/metrics_by_country.png) · [gender](assets/figures/metrics_by_gender.png) · [device](assets/figures/metrics_by_device.png).

## Project files

```text
.
├── README.md
├── sql/
│   ├── 01_conversion_rate.sql
│   ├── 02_average_spend.sql
│   ├── 03_user_activity_export.sql
│   ├── 04_country_gender_segments.sql
│   └── README.md
├── analysis/
│   └── reproduce_summary.py
├── data/
│   ├── experiment_summary.csv
│   ├── statistical_results.csv
│   └── README.md
├── docs/
│   ├── methodology.md
│   └── sql_refactoring_notes.md
├── assets/
│   ├── figures/
│   └── presentation/
│       └── glowbox_ab_test_presentation.pdf
└── .gitignore
```

[View the original presentation](assets/presentation/glowbox_ab_test_presentation.pdf).

### Reproduce the summary from a local export

A user-level activity export is intentionally **not included** in the public repository. If you have the original CSV locally:

```bash
python analysis/reproduce_summary.py --input "CSV query_results with ADV 2 j-d & dt.csv"
```

Only Python's standard library is required for this validation script. The SQL files target PostgreSQL-style schema conventions; adapt table/column names to your database. The script reproduces the summary from the existing derived CSV and **does not recreate original source transactions from scratch**.

## Data handling and limitations

- The provided joined CSV had **49,082 rows** but only **48,943 unique users**: counting rows would overstate the conversion denominator.
- Conversion means **positive spend**, not just the presence of a non-null transaction record.
- Group-level average spend includes non-purchasers, rather than only paying customers.
- No raw individual-level identifiers, raw activity exports or redundant spreadsheet copies are included in this portfolio.
- The reported spend p-value and confidence intervals come from the original coursework, not independently recomputed from a specified spend-test procedure.
- Segment views are descriptive and may have small samples or missing device labels.
- A p-value does **not** mean “the probability results are due to chance.”
- Some chart exports represent the original 2023 project and have not been independently recalculated.

## Skills demonstrated

**SQL querying** · **data cleaning** · **experiment design** · **conversion metrics** · **confidence intervals** · **hypothesis testing** · **dashboard communication** · **business recommendations**

**Credits:** Individual MasterSchool course portfolio. Original presentation and analysis by Zeinab Askari Nejad Amiri. No proprietary dataset or company internal analysis is claimed.
