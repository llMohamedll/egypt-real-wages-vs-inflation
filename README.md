# Egypt Real Wages 2020–2024: Quarterly Analysis by Economic Activity & Gender

[![Python](https://img.shields.io/badge/Python-3.10+-blue.svg)](https://python.org)
[![Jupyter](https://img.shields.io/badge/Jupyter-Notebook-orange.svg)](https://jupyter.org)
[![Plotly](https://img.shields.io/badge/Plotly-Interactive-3F4F75.svg)](https://plotly.com)
[![License](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)

> **Portfolio project** — Quarterly analysis of real wages and purchasing power in Egypt
> (2020 Q1 – 2024 Q4) using ILOSTAT quarterly wage data (sourced from the CAPMAS Labour Force
> Survey) by economic activity and gender, deflated with a CPI index reconstructed from Central
> Bank of Egypt year-on-year inflation. Includes an interactive Plotly dashboard, a SQL query
> set, and a fully reproducible data pipeline.

**Live dashboard**: https://llmohamedll.github.io/egypt-real-wages-vs-inflation/outputs/egypt_wages_dashboard.html

![Dashboard](outputs/egypt_wages_dashboard.png)

---

## Key findings

| Metric | Value | Context |
|--------|-------|---------|
| **Real wage change (2020 Q1 → 2024 Q4)** | **−8.5%** | Cumulative decline despite nominal growth |
| **Nominal wage growth (same period)** | **+101.2%** | 2,699 → 5,431 EGP/month |
| **CPI growth (same period)** | **+120.0%** | Reconstructed from CBE YoY inflation |
| **Deepest point** | **−17.5%** | 2024 Q1, cumulative real wage |
| **Worst real wage YoY** | **−11.9%** | 2023 Q1 (post-devaluation inflation spike) |
| **Purchasing-power gap (2024 Q4)** | **54.5%** | Share of the 2024 wage that merely restores 2020 Q1 purchasing power |
| **Worst sector** | **Financial & insurance** | −21.7% cumulative (trough −34.6% in 2024 Q1) |
| **Best sector** | **Mining & quarrying** | +26.2% cumulative |
| **Gender gap (2024 Q4, real)** | **Male +18.8%** | Male 2,534 EGP vs Female 2,132 EGP |

**The shape of the story**: real wages were roughly flat through 2020–2022, fell sharply once
inflation accelerated after the 2022 devaluation, bottomed in **2024 Q1 (−17.5% vs 2020 Q1)**,
and then recovered as nominal wage growth (+30.4% YoY in 2024 Q4) overtook CPI growth
(+25.4% YoY). By 2024 Q4 real wages were growing again year-on-year (**+4.0%**) but remained
**8.5% below** their 2020 Q1 level.

> **Note on wage levels**: ILOSTAT (CAPMAS Labour Force Survey) annual averages run 22–24%
> below the CAPMAS *enterprise* bulletins (2022: 3,238 vs 4,284; 2023: 3,888 vs 5,005;
> 2024: 4,937 vs 6,336 EGP) because they come from a household survey. All headline results are
> therefore reported as **changes**, which are far more robust to that level difference than
> absolute EGP figures. See [Notes & limitations](#-notes--limitations).

---

## Dashboard

| Format | File | Notes |
|--------|------|-------|
| **Interactive (CDN)** | [`outputs/egypt_wages_dashboard.html`](outputs/egypt_wages_dashboard.html) | 31 KB — needs internet for Plotly.js; this is the GitHub Pages build |
| **Offline single file** | [`outputs/egypt_wages_dashboard_local.html`](outputs/egypt_wages_dashboard_local.html) | 4.6 MB — Plotly.js embedded, opens anywhere |
| **Static image** | [`outputs/egypt_wages_dashboard.png`](outputs/egypt_wages_dashboard.png) | 3000 × 2400 PNG for README/reports |
| **Individual charts** | [`outputs/charts/`](outputs/charts/) | 6 interactive HTML charts (CDN, ~10–20 KB each) |

### Dashboard panels (2 × 2)

| # | Panel | Encoding |
|---|-------|----------|
| **①** | Nominal vs real wages — total | Lines: nominal (blue) vs real (red, dashed); bars: purchasing-power gap (orange) |
| **②** | Purchasing-power gap & real wage YoY — total | Bars: gap (orange); line: real wage YoY % (green) |
| **③** | Cumulative real wage change by sector | 20 activity lines, cumulative % since 2020 Q1 |
| **④** | Real wage by gender — total activity | Solid: real wage; dotted: cumulative % — male vs female |

Legends occupy dedicated bands (types on top, gender under panel ④, sectors in a compact strip at
the bottom) so no legend overlaps a panel.

---

## Quick start

```bash
git clone https://github.com/llMohamedll/egypt-real-wages-vs-inflation.git
cd egypt-real-wages-vs-inflation
pip install -r requirements.txt

make data        # rebuild the CPI index from the raw CBE YoY workbook
make analysis    # execute the notebook -> CSV, charts, dashboard, PNG
make sql         # run the SQL queries against the processed CSV
```

Or open the notebook directly: `jupyter lab notebooks/01_analysis.ipynb` and run all cells.
No API calls and no network access are needed — all source data is in `data/`.

### Inputs already in the repository

| File | Contents |
|------|----------|
| `data/raw/cbe/cbe_inflation_historical.xlsx` | CBE monthly headline YoY inflation, Jan 2020 – Dec 2024 (60 months) |
| `data/raw/ilostat/ilostat_earnings_raw.csv` | ILOSTAT earnings extract (79,388 rows, all countries) |
| `data/interim/capmas_wages_quarterly.xlsx` | Egypt subset: 1,332 rows (year × quarter × activity × gender) |
| `data/interim/cbe_cpi_monthly.xlsx` | Reconstructed monthly CPI index |
| `data/interim/cbe_cpi_quarterly_rebased.xlsx` | Quarterly averages, 2020 Q1 = 100 |

---

## Project structure

```
egypt-real-wages-vs-inflation/
├── README.md
├── Makefile                       # data / analysis / sql targets
├── requirements.txt
├── LICENSE                        # MIT
├── data/
│   ├── raw/
│   │   ├── ilostat/ilostat_earnings_raw.csv
│   │   └── cbe/cbe_inflation_historical.xlsx
│   ├── interim/
│   │   ├── capmas_wages_quarterly.xlsx
│   │   ├── cbe_cpi_monthly.xlsx              ← built by scripts/build_cpi_index.py
│   │   └── cbe_cpi_quarterly_rebased.xlsx    ← built by scripts/build_cpi_index.py
│   ├── processed/
│   │   └── egypt_real_wages_quarterly_analysis.csv
│   └── README.md                  # sources, licences, lineage, data dictionary
├── notebooks/
│   └── 01_analysis.ipynb          # 9-step analysis pipeline
├── scripts/
│   └── build_cpi_index.py         # CBE YoY -> monthly/quarterly CPI index
├── sql/
│   ├── sector_ranking.sql         # sector league table + troughs
│   ├── gender_gap.sql             # male vs female by quarter
│   ├── inflation_impact.sql       # nominal vs CPI vs real by quarter
│   └── run_all.py                 # loads the CSV into SQLite and runs every query
├── outputs/
│   ├── egypt_wages_dashboard.html        # CDN build (GitHub Pages)
│   ├── egypt_wages_dashboard_local.html  # self-contained offline build
│   ├── egypt_wages_dashboard.png
│   └── charts/chart1..6_*.html
└── reports/
    └── project_report.md
```

---

## Analysis pipeline

| Step | What happens | Where |
|------|--------------|-------|
| **0** | Rebuild the CPI index from CBE YoY (`CPI_t = CPI_{t−12} × (1 + YoY_t)`), validated against every published YoY value | `scripts/build_cpi_index.py` |
| **1** | Load wages and CPI; define paths and outputs | notebook cell 1–2 |
| **2** | Merge on year-quarter, compute real wage, cumulative %, YoY, purchasing-power gap | cell 3 |
| **3** | Exploratory checks: distributions, missing values, annual averages vs CAPMAS bulletins | cell 4 |
| **4** | Key metrics: total series, sector ranking, gender comparison, trough & recovery | cell 5 |
| **5** | Export processed CSV | cell 6 |
| **6** | Six individual Plotly charts | cell 7 |
| **7** | 2 × 2 dashboard (CDN + offline + PNG) | cell 8 |
| **8** | Summary and output inventory | cell 9 |
| **9** | SQL analysis over the processed CSV | `sql/` |

### CPI reconstruction (important)

The CBE publication reports **year-on-year changes only**. Recovering a monthly index is an exact
recurrence once 12 months of history exist:

```
CPI_t = CPI_{t−12} × (1 + YoY_t / 100)
```

The first 12 months of the extract (2020) have no 12-month anchor, so they use a linear
approximation `CPI_t = CPI_{t−1} × (1 + YoY_t/12)`; inflation was ~5% then, so the induced error
is below 0.1 pp. From 2021 Q1 onward the index reproduces every published YoY value to
**0.0000 pp** — see `scripts/build_cpi_index.py --check`.

> **Correction (Nov 2026)**: earlier versions of this project applied the `/12` approximation to
> *every* month. Because Egyptian YoY inflation rose from ~5% (2021) to ~38% (2023) and fell back
> to ~24% (2024), that approximation lagged the true path by about a year, and the interim CPI
> file also dropped June–July 2024 while tripling January 2024 (the raw workbook labels those
> months `Jen`, `Mars`, `April`, `july`, `june`). Both problems are fixed; the headline numbers
> moved from −10.3% to **−8.5%** real cumulative change and from +124% to **+120%** CPI growth.

---

## Sectoral performance (total gender, 2020 Q1 → 2024 Q4)

| Rank | Sector | Cumulative | Trough | Trough quarter | Status |
|------|--------|-----------|--------|----------------|--------|
| 1 (worst) | K. Financial & insurance | **−21.7%** | −34.6% | 2024 Q1 | partial |
| 2 | J. Information & communication | −17.7% | −29.5% | 2024 Q1 | partial |
| 3 | F. Construction | −17.5% | −24.6% | 2024 Q1 | partial |
| 4 | E. Water supply & waste | −15.1% | −27.2% | 2024 Q1 | partial |
| 5 | H. Transportation & storage | −15.1% | −24.4% | 2024 Q1 | partial |
| 6 | D. Electricity & gas | −14.5% | −25.7% | 2024 Q2 | partial |
| 7 | N. Administrative & support | −14.1% | −25.6% | 2024 Q1 | partial |
| 8 | M. Professional & technical | −13.8% | −22.2% | 2024 Q1 | partial |
| 9 | I. Accommodation & food | −13.1% | −20.5% | 2024 Q2 | partial |
| 10 | L. Real estate | −12.3% | −23.4% | 2023 Q3 | partial |
| 11 | G. Wholesale & retail trade | −12.0% | −23.1% | 2024 Q1 | partial |
| 12 | C. Manufacturing | −10.1% | −20.3% | 2024 Q1 | partial |
| 13 | R. Arts & recreation | −9.1% | −32.7% | 2020 Q2 | partial |
| 14 | O. Public administration | −7.6% | −15.5% | 2024 Q1 | partial |
| 15 | P. Education | −3.0% | −8.6% | 2023 Q4 | partial |
| 16 | Q. Health & social work | −0.8% | −16.7% | 2024 Q1 | partial |
| 17 | S. Other services | −0.8% | −9.8% | 2024 Q1 | partial |
| 18 | A. Agriculture | **+2.4%** | −6.1% | 2020 Q2 | recovered |
| 19 | T. Households as employers | +3.6% | −12.8% | 2020 Q3 | recovered |
| 20 (best) | B. Mining & quarrying | **+26.2%** | −15.3% | 2024 Q1 | recovered |

Two additional categories are present in the source but excluded from the league table:
`U. Extraterritorial organizations` has no usable 2020 Q1 base, and
`X. Not elsewhere classified` ends in 2024 Q3 (no 2024 Q4 observation), so neither can be ranked
on the same 2020 Q1 → 2024 Q4 basis.

> **Why the total (−8.5%) differs from the sector range**: the ILOSTAT "Total" row is an
> independently reported economy-wide aggregate, not the sum of the sector rows. The spread
> between sectors therefore reflects both genuine differences and workforce composition shifts
> between sectors; the two figures are not expected to reconcile arithmetically.

---

## Tech stack

| Layer | Tools |
|-------|-------|
| Data | pandas, numpy, openpyxl |
| Visualisation | plotly (`graph_objects`, `subplots`), kaleido (PNG export) |
| SQL | sqlite3, window functions (SQLite ≥ 3.25) |
| Exports | HTML (CDN + self-contained), PNG, CSV, Excel |
| Environment | JupyterLab, `make` |

---

## Notes & limitations

| Item | Detail |
|------|--------|
| **Wage source** | ILOSTAT (CAPMAS Labour Force Survey) — household survey, self-reported wages |
| **CPI source** | CBE monthly headline inflation (YoY %), reconstructed to an index and rebased to 2020 Q1 = 100 |
| **Level discrepancy** | ILOSTAT LFS 22–24% below CAPMAS enterprise bulletins — results are reported as changes |
| **Missing wages** | 63 of 1,332 activity × gender × quarter cells (4.7%), plus 48 combinations absent from the grid entirely; concentrated in Female Mining, Real Estate, Extraterritorial (U) and Not elsewhere classified (X) |
| **Small samples** | Mining, Real Estate and X have very small samples — read their point estimates with care |
| **Quarterly noise** | Household-survey composition can move female wages several percent between adjacent quarters (e.g. 2021 Q2 → Q3); use YoY or 4-quarter averages for trend claims |
| **Single base** | Level comparisons are anchored to 2020 Q1; no chain-linking across sub-periods |
| **Purchasing-power gap** | Defined as `1 − 100/CPI`: the share of the *latest* nominal wage needed merely to restore 2020 Q1 purchasing power. It is a CPI transform, **not** a measure of how much of the wage was lost — that is the real wage change (−8.5%) |
| **2020 CPI path** | The first 12 reconstructed months rest on a `/12` approximation; they are also the index base, and the implied error there is < 0.1 pp |

### Further limitations

| Limitation | Mitigation |
|------------|------------|
| Household survey (self-reported) | Noted in methodology; cross-checked against enterprise figures |
| LFS vs enterprise wage gap (22–24%) | Report percentage changes, note the discrepancy |
| CPI rebuilt from YoY (no official index levels) | Exact 12-month chaining; validated to 0.0000 pp against published YoY |
| CPI is national headline, not sector-specific | Sector results use a common deflator — real *differences* between sectors are unaffected by the CPI level, but each sector's true deflator may differ |
| Small N in Mining, Real Estate, X | Flagged above and in the report |

---

## License

MIT — see [LICENSE](LICENSE).

**Data sources**
- **ILOSTAT / CAPMAS Labour Force Survey** — quarterly wages by activity (ISIC Rev.4) and gender — [ilostat.ilo.org](https://ilostat.ilo.org/)
- **Central Bank of Egypt** — monthly headline inflation (YoY %) — [cbe.org.eg statistics](https://www.cbe.org.eg/en/EconomicResearch/Statistics/Pages/default.aspx)
- **CAPMAS** — monthly consumer price index — [capmas.gov.eg](https://www.capmas.gov.eg/)

## Related

- [Full project report](reports/project_report.md)
- [Data documentation](data/README.md)
- [Live dashboard](https://llmohamedll.github.io/egypt-real-wages-vs-inflation/outputs/egypt_wages_dashboard.html)
- [CAPMAS](https://www.capmas.gov.eg/) · [CBE](https://www.cbe.org.eg/en/EconomicResearch/Statistics/Pages/default.aspx) · [ILOSTAT](https://ilostat.ilo.org/)
