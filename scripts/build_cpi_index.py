#!/usr/bin/env python3
"""Rebuild the Egypt CPI index from CBE year-on-year inflation.

The CBE "Inflations Historical" publication reports only year-on-year (%)
changes, never index levels. Recovering a monthly index from YoY is an exact
recurrence:

    CPI_t = CPI_{t-12} * (1 + YoY_t / 100)                      (exact)

The previous version of this project instead applied a linear approximation to
every month:

    CPI_t = CPI_{t-1} * (1 + YoY_t / 12)                        (approximate)

which uses the *annual* rate as if it were the *current month's* growth. Because
YoY inflation in Egypt rose from ~5% (2021) to ~38% (2023) and back to ~24%
(2024), the approximation lags the true path by roughly a year: it understates
the index while inflation is accelerating and overstates it while inflation is
falling. Comparing the implied 12-month change of the built index against the
published YoY (see `validate()` below) shows deviations of up to 15 pp.

The first 12 months have no CPI_{t-12} in the source (the extract starts in
Jan 2020), so only Feb 2020 - Dec 2020 use the /12 approximation. Inflation
then was ~5%, where the error is below 0.1 pp.

Usage:
    python scripts/build_cpi_index.py            # writes data/interim/*.xlsx
    python scripts/build_cpi_index.py --check    # validate only, no writes
"""

from __future__ import annotations

import argparse
import sys
from pathlib import Path

import numpy as np
import pandas as pd

ROOT = Path(__file__).resolve().parents[1]
RAW = ROOT / "data" / "raw" / "cbe" / "cbe_inflation_historical.xlsx"
OUT_MONTHLY = ROOT / "data" / "interim" / "cbe_cpi_monthly.xlsx"
OUT_QUARTERLY = ROOT / "data" / "interim" / "cbe_cpi_quarterly_rebased.xlsx"

# The raw publication mixes English and French abbreviations and has typos in
# the 2024 rows ("Jen", "Mars", "April", "july", "june"). A strict three-letter
# lookup silently drops those months.
MONTHS = {
    "jan": 1, "jen": 1, "january": 1, "janvier": 1,
    "feb": 2, "february": 2, "fevrier": 2,
    "mar": 3, "mars": 3, "march": 3,
    "apr": 4, "april": 4, "avril": 4,
    "may": 5, "mai": 5,
    "jun": 6, "june": 6, "juin": 6,
    "jul": 7, "july": 7, "juillet": 7,
    "aug": 8, "aout": 8, "august": 8,
    "sep": 9, "sept": 9, "september": 9,
    "oct": 10, "october": 10, "octobre": 10,
    "nov": 11, "november": 11, "novembre": 11,
    "dec": 12, "december": 12, "decembre": 12,
}


def load_yoy(path: Path = RAW) -> pd.DataFrame:
    df = pd.read_excel(path)
    df.columns = ["date_str", "headline_yoy", "core_yoy", "admin_yoy", "veg_yoy"]
    df["yoy"] = df["headline_yoy"].astype(str).str.replace("%", "", regex=False).astype(float)

    def parse(label: str) -> tuple[int, int]:
        year_s, month_s = str(label).split("-")
        key = month_s.strip().lower()
        if key not in MONTHS:
            raise ValueError(f"unrecognised month label: {label!r}")
        return int(year_s), MONTHS[key]

    parsed = [parse(v) for v in df["date_str"]]
    df["year"] = [p[0] for p in parsed]
    df["month"] = [p[1] for p in parsed]
    df = df.sort_values(["year", "month"]).reset_index(drop=True)

    dupes = df.duplicated(["year", "month"], keep=False)
    if dupes.any():
        raise ValueError(f"duplicate year-month rows:\n{df.loc[dupes, ['date_str', 'year', 'month']]}")
    # Every month from Jan 2020 to Dec 2024 must be present exactly once.
    expected = pd.date_range("2020-01-01", "2024-12-01", freq="MS")
    actual = pd.to_datetime(df["year"].astype(str) + "-" + df["month"].astype(str) + "-01")
    missing = set(expected) - set(actual)
    if missing:
        raise ValueError(f"missing months: {sorted(m.isoformat() for m in missing)}")
    return df


def build_index(df: pd.DataFrame) -> pd.DataFrame:
    """Return df with cpi_index (Jan 2020 = 100) and cpi_rebased (2020 Q1 avg = 100)."""
    yoy = df["yoy"].to_numpy()
    idx = np.empty(len(df))
    idx[0] = 100.0
    # Months 1-11 lack a t-12 anchor: linear approximation, inflation was ~5%.
    for t in range(1, 12):
        idx[t] = idx[t - 1] * (1 + yoy[t] / 1200)
    # From Jan 2021 onward the exact 12-month recurrence applies.
    for t in range(12, len(df)):
        idx[t] = idx[t - 12] * (1 + yoy[t] / 100)
    df = df.copy()
    df["cpi_index"] = idx
    df["quarter"] = ((df["month"] - 1) // 3) + 1
    base = df.loc[df["quarter"] == 1, "cpi_index"].iloc[:3].mean()
    if df["year"].iloc[:3].ne(2020).any():
        raise ValueError("2020 Q1 is not the first quarter in the series")
    df["cpi_rebased"] = df["cpi_index"] / base * 100
    return df


def validate(df: pd.DataFrame) -> float:
    """Implied 12-month change of the built index vs the published YoY."""
    implied = (df["cpi_index"] / df["cpi_index"].shift(12) - 1) * 100
    err = (implied - df["yoy"]).iloc[12:]
    print(f"validation: max |implied YoY - CBE YoY| = {err.abs().max():.4f} pp "
          f"over {len(err)} months (2021-01 .. 2024-12)")
    return err.abs().max()


def quarterly(df: pd.DataFrame) -> pd.DataFrame:
    q = (df.groupby(["year", "quarter"])
           .agg(cpi_index=("cpi_index", "mean"), cpi_rebased=("cpi_rebased", "mean"))
           .reset_index())
    q["year"] = q["year"].astype(int)
    q["quarter"] = q["quarter"].astype(int)
    # Rebase on the 2020 Q1 value so the quarterly series is exactly 100 at base.
    q["cpi_rebased"] = q["cpi_rebased"] / q["cpi_rebased"].iloc[0] * 100
    return q


def main(argv: list[str] | None = None) -> int:
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("--check", action="store_true", help="validate only; write nothing")
    args = ap.parse_args(argv)

    df = build_index(load_yoy())
    worst = validate(df)
    q = quarterly(df)

    print(f"index growth 2020Q1 -> 2024Q4: {q.cpi_rebased.iloc[-1] - 100:+.1f}% "
          f"(2020 Q1 = 100.0, 2024 Q4 = {q.cpi_rebased.iloc[-1]:.1f})")
    if worst > 0.01:
        print("error: reconstruction does not reproduce the published YoY", file=sys.stderr)
        return 1
    if args.check:
        return 0

    OUT_MONTHLY.parent.mkdir(parents=True, exist_ok=True)
    df[["year", "month", "cpi_index", "quarter", "cpi_rebased"]].to_excel(OUT_MONTHLY, index=False)
    q.to_excel(OUT_QUARTERLY, index=False)
    print(f"wrote {OUT_MONTHLY.relative_to(ROOT)} ({len(df)} rows)")
    print(f"wrote {OUT_QUARTERLY.relative_to(ROOT)} ({len(q)} rows)")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
