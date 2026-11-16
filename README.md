# Egypt Real Wages 2020–2024: Quarterly Analysis by Economic Activity & Gender

[![Python](https://img.shields.io/badge/Python-3.9+-blue.svg)](https://python.org)
[![Jupyter](https://img.shields.io/badge/Jupyter-Notebook-orange.svg)](https://jupyter.org)
[![Plotly](https://img.shields.io/badge/Plotly-Interactive-3F4F75.svg)](https://plotly.com)
[![License](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)

> **Portfolio Project (Data Template)** — Framework for quantifying purchasing power erosion in Egypt (2020 Q1 – 2024 Q4) using quarterly CAPMAS wage data by economic activity and gender, with monthly CPI from CBE/CAPMAS converted to quarterly averages.
> 
> ⚠️ **Current wage/CPI data is SAMPLE/placeholder** — Replace `data/raw/capmas_wages_quarterly.xlsx` and `data/raw/cbe_cpi_monthly.xlsx` with official data before drawing conclusions.

---

## 🎯 Key Finding (with Sample Data)

> **Using placeholder data**: The analysis framework tracks real wages across ~20 quarters, broken down by 21 economic activities and gender (Male/Female/Total).
> 
> **With real data**: Expect to see sharp real wage erosion during 2022-2023 inflation crisis, with sectoral variation (construction, tourism, manufacturing most affected) and gender disparities. The 2022-2023 period saw headline inflation peak above 30%.

---

## 📊 Dashboard

| Format | Link | Notes |
|--------|------|-------|
| **Interactive (offline)** | [`outputs/egypt_wages_dashboard_standalone.html`](outputs/egypt_wages_dashboard_standalone.html) | ~14 KB — open in browser, works offline |
| **Static PDF** | [`outputs/egypt_wages_dashboard.pdf`](outputs/egypt_wages_dashboard.pdf) | GitHub renders natively |

> **To view interactive dashboard**: Download `egypt_wages_dashboard_standalone.html` and open in browser. For web deployment, enable GitHub Pages on the repo.

### Dashboard Panels (Chart 1-5)
| Chart | Title | Insight |
|-------|-------|---------|
| **1** | Nominal vs Real Wages (Total) | Divergence shows inflation erosion |
| **2** | Real Wage by Economic Activity | Top 8 sectors: cumulative % change since 2020 Q1 |
| **3** | Real Wages by Gender & Gender Gap | Dual axis: lines=real wages, bars=gender gap % |
| **4** | Purchasing Power Gap by Sector (Heatmap) | Red=erosion, Blue=gain, by quarter & sector |
| **5** | CPI Trend (Rebased) | Quarterly CPI, 2020 Q1 = 100 |

---

## 🚀 Quick Start

```bash
# 1. Clone and enter
git clone https://github.com/YOUR_USERNAME/egypt-real-wages-vs-inflation.git
cd egypt-real-wages-vs-inflation

# 2. Install dependencies
pip install -r requirements.txt

# 3. REPLACE SAMPLE DATA WITH OFFICIAL DATA
#    Edit data/raw/capmas_wages_quarterly.xlsx with real quarterly wages by activity & gender
#    Edit data/raw/cbe_cpi_monthly.xlsx with real monthly CPI from CBE/CAPMAS

# 4. Open notebook
jupyter lab notebooks/01_analysis.ipynb

# 5. Run all cells
```

### Data Setup
The notebook uses:
- **CAPMAS Quarterly Wages** (`data/raw/capmas_wages_quarterly.xlsx`) — **REPLACE with official data**
  - Columns: year, quarter, economic_activity, gender, avg_monthly_wage_egp
  - Coverage: 2020 Q1 – 2024 Q4, ~21 activities × 3 genders = ~63 series
- **CBE Monthly CPI** (`data/raw/cbe_cpi_monthly.xlsx`) — **REPLACE with official data**
  - Columns: year, month, cpi_index
  - Converted to quarterly average in notebook
- **Base Quarter**: 2020 Q1 = 100 (CPI rebased)

> **Critical**: Replace both data files with official data before running for real analysis.

---

## 📁 Project Structure

```
egypt-real-wages-vs-inflation/
├── README.md
├── requirements.txt
├── .gitignore
├── LICENSE
├── data/
│   ├── raw/                     ← Original unmodified data
│   │   ├── capmas_wages_quarterly.xlsx  ← REPLACE with official CAPMAS quarterly data
│   │   └── cbe_cpi_monthly.xlsx         ← REPLACE with official CBE monthly CPI
│   ├── processed/               ← Cleaned data (auto-generated)
│   │   └── egypt_real_wages_quarterly_analysis.csv
│   └── README.md                ← Sources, licenses, lineage
├── notebooks/
│   └── 01_analysis.ipynb        ← Complete analysis (9 steps)
├── outputs/                     ← Charts & dashboard (auto-generated)
│   ├── egypt_wages_dashboard_standalone.html
│   ├── egypt_wages_dashboard.html
│   ├── egypt_wages_dashboard.pdf
│   └── chart*.png
└── reports/
    └── project_report.md        ← Full documentation
```

---

## 📈 Analysis Pipeline (9 Steps)

| Step | Description |
|------|-------------|
| **1** | Define objective: purchasing power erosion 2020-2024 by sector & gender |
| **2** | Collect: CAPMAS quarterly wages + CBE monthly CPI |
| **3** | Clean & prepare: CPI monthly→quarterly average, rebase to 2020 Q1=100, merge, compute real wages |
| **4** | Explore: summary stats, data quality, annual average verification vs CAPMAS bulletins |
| **5** | Analyze: sectoral performance (worst/best), gender gap, trough & recovery timing |
| **6** | Interpret: key insights generation |
| **7** | Visualize: 5 individual Plotly charts |
| **8** | Export: CSV, dashboard (HTML + PDF), individual charts |
| **9** | Summary & documentation |

---

## 📊 Expected Metrics (After Real Data)

| Metric | Expected Range (Post-Real-Data) |
|--------|----------------------------------|
| Real Wage Change (2020 Q1 base) | Negative (erosion), especially 2022-2023 |
| Nominal Wage Change (2020 Q1 base) | Positive ~50-100% |
| Purchasing Power Gap | Negative (erosion) |
| Peak Headline Inflation (YoY) | 30%+ (2022-2023) |
| Worst Sector (real wage) | Construction, Accommodation, Manufacturing |
| Best Sector (real wage) | Financial, ICT, Public Admin |
| Gender Gap (real wage) | Male > Female, likely widening |

### Known Crisis Periods
| Period | Driver | Expected Impact |
|--------|--------|-----------------|
| 2022 Q1-Q4 | Ukraine war, global inflation | Sharp real wage decline |
| 2023 Q1-Q4 | Currency devaluation, local inflation | Severe erosion, peak inflation |
| 2024 | Tight monetary policy, moderating inflation | Gradual recovery |

---

## 🛠 Tech Stack

| Category | Tools |
|----------|-------|
| **Data** | pandas, numpy |
| **Viz** | plotly.graph_objects, plotly.subplots, plotly.express |
| **Export** | HTML, PDF, CSV, Excel |

---

## ⚠️ Notes & Limitations

| Item | Status |
|------|--------|
| `data/raw/capmas_wages_quarterly.xlsx` | **SAMPLE DATA** — replace with official CAPMAS quarterly bulletins |
| `data/raw/cbe_cpi_monthly.xlsx` | **SAMPLE DATA** — replace with official CBE monthly CPI |
| CPI Base | 2020 Q1 = 100 (consistent across series) |
| Coverage | Formal enterprises only (excludes informal sector ~60%) |
| Sample | Composition may vary quarter to quarter |

### Limitations (to address with real data)
| Limitation | Mitigation |
|------------|------------|
| Formal sector only | Supplement with HIECS household surveys for informal |
| Sample composition varies | Note in methodology; use consistent definitions |
| CPI monthly→quarterly average | Validate against CAPMAS published quarterly CPI |
| Single base quarter (2020 Q1) | Could implement chain-linking for robustness |
| Economic activity granularity | Some sectors may have small sample sizes |

---

## 📄 License

MIT License — see [LICENSE](LICENSE)

**Data Sources**:
- CAPMAS: Public statistics (verify current terms) — Quarterly Wage Bulletin
- CBE: Public statistics (verify current terms) — Monthly CPI / Inflation Section
- CAPMAS: Public statistics — Monthly CPI (Headline)

---

## 🔗 Related

- [Full Project Report](reports/project_report.md)
- [Data Documentation](data/README.md)
- [CAPMAS Official Statistics](https://www.capmas.gov.eg/)
- [CBE Economic Research](https://www.cbe.org.eg/en/EconomicResearch/Statistics/Pages/default.aspx)
- [ILOSTAT - Wage Statistics](https://ilostat.ilo.org/)

---

## 📝 To-Do for Production Use

- [ ] Replace `data/raw/capmas_wages_quarterly.xlsx` with official CAPMAS quarterly bulletin data (2020 Q1 – 2024 Q4)
- [ ] Replace `data/raw/cbe_cpi_monthly.xlsx` with official CBE monthly CPI data (Jan 2020 – Dec 2024)
- [ ] Verify annual averages align with CAPMAS bulletins: 2022=4,284, 2023=5,005, 2024=6,336 EGP
- [ ] Confirm CPI base year consistency (2020 Q1 = 100 for entire series)
- [ ] Add sectoral breakdown if data available
- [ ] Extend to 2025 when data published

---

*Generated from `notebooks/01_analysis.ipynb` — all cells executable end-to-end. Replace sample data before relying on results.*
