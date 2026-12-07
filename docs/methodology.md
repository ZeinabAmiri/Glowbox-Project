# Methodology, statistical interpretation and limitations

## Experiment
MasterSchool Glowbox course project. A/B test over 13 days in 2023: control A versus banner treatment B.

- Assigned users: A = 24,343; B = 24,600.
- Purchasers: A = 955; B = 1,139.
- Conversion rate: purchasing users / assigned users.
- Average spend: total spending divided by assigned users, **including zero spend**.
- Source: original experiment deck plus supplied joined CSV.

## Results
A conversion = 955 / 24,343 = 3.923099%. B conversion = 1,139 / 24,600 = 4.630081%.
Difference B−A = 0.706982 percentage points (relative uplift ≈ 18.02%).
The two-proportion pooled z test gives z ≈ 3.8643 and p ≈ 0.0001114 (two-sided). Original workbook gives a 95% interval [0.348605, 1.065359] percentage points for the conversion rate difference.

Mean spend per assigned user A = $3.374518, B = $3.390867; difference = +$0.016348. The original workbook gives a 95% interval [$−0.438661, +$0.471358]; slides report spend p = 0.94386. The source does not establish exactly which variance estimator/test generated that spend p-value, so it is cited as reported, not recreated independently.

## Interpretation
There is evidence of a change in the conversion proportion. There is **not** evidence of a statistically detectable change in mean spend per assigned user under the reported analysis. Failing to reject a null hypothesis does not prove that the effect is zero. A p-value does not give the probability that a result is “due to chance.”

The deck recommends continuing the mobile banner. A production rollout would still need experiment-quality checks (randomization, instrumentation, peeking/multiple tests, time coverage) and decision economics.

## Data quality
Submitted joined user-date-device CSV: 49,082 rows, 48,943 distinct users, because some users occur multiple times. Event rows cannot be treated as independent participants. Country, gender and device cuts are exploratory. Some records do not have a recorded device or activity date. Aggregating transaction-level data after a non-unique join may double count revenue if multiple assignment rows exist; validate uniqueness of `groups.uid` in the actual source database.

## Confidence intervals and artifacts
Source spreadsheets `Confidence Intervals for ADV 1_CR.xlsx` and `Confidence Intervals for ADV 1_Spent.xlsx` each contain three entries (lower, estimate, upper). Their numeric outputs are preserved in [statistical_results.csv](../data/statistical_results.csv); original binary spreadsheets and user-level exports are not necessary for the public code portfolio.
