#!/usr/bin/env python3
"""Check Glowbox experiment metrics from the original joined user/date CSV.

Only aggregate metrics are printed; no user IDs are written to output.
The supplied export contains repeated users across activity dates/devices.
Requires Python 3.8+ and no third-party packages.
"""
import argparse
import csv
import math
from collections import defaultdict


def summarize(path):
    users = defaultdict(lambda: {"converted": 0, "spend": 0.0, "rows": 0})
    n_rows = 0
    with open(path, newline="", encoding="utf-8-sig") as file:
        for record in csv.DictReader(file):
            group = record["test_group"].strip()
            user_id = record["user_id"].strip()
            if group not in ("A", "B") or not user_id:
                continue
            key = (group, user_id)
            value = users[key]
            value["converted"] = max(value["converted"], int(float(record["converted"] or 0)))
            value["spend"] += float(record["total_spent"] or 0)
            value["rows"] += 1
            n_rows += 1

    results = {}
    for group in ("A", "B"):
        rows = [v for (g, _), v in users.items() if g == group]
        n_users = len(rows)
        converters = sum(v["converted"] for v in rows)
        spend = sum(v["spend"] for v in rows)
        results[group] = {
            "users": n_users,
            "converters": converters,
            "conversion": converters / n_users,
            "total_spend": spend,
            "mean_spend": spend / n_users,
        }

    a, b = results["A"], results["B"]
    pooled = (a["converters"] + b["converters"]) / (a["users"] + b["users"])
    error = math.sqrt(pooled * (1 - pooled) * (1 / a["users"] + 1 / b["users"]))
    z = (b["conversion"] - a["conversion"]) / error
    two_sided_p = math.erfc(abs(z) / math.sqrt(2))

    print(f"Joined rows: {n_rows:,}; unique user-group pairs: {len(users):,}")
    print("Group  Users   Buyers   Conversion %   Total spend $   Spend/user $")
    for group, r in results.items():
        print(f"{group:>5}  {r['users']:>5}   {r['converters']:>6}   "
              f"{r['conversion'] * 100:>12.4f}   {r['total_spend']:>13.2f}   "
              f"{r['mean_spend']:>12.4f}")
    print(f"Conversion difference B-A: {(b['conversion']-a['conversion'])*100:.6f} percentage points")
    print(f"Relative conversion uplift: {(b['conversion']/a['conversion'] - 1)*100:.3f}%")
    print(f"Pooled two-proportion z: {z:.5f}; two-sided p: {two_sided_p:.9f}")
    print(f"Spend per user difference B-A: ${b['mean_spend']-a['mean_spend']:.6f}")
    return results


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--input", required=True, help="Local joined CSV file; NOT tracked in Git")
    options = parser.parse_args()
    summarize(options.input)
