# Egypt Real Wages vs Inflation Analysis (2000-2023)

[![Python](https://img.shields.io/badge/Python-3.9+-blue.svg)](https://python.org)
[![Jupyter](https://img.shields.io/badge/Jupyter-Notebook-orange.svg)](https://jupyter.org)
[![Plotly](https://img.shields.io/badge/Plotly-Interactive-3F4F75.svg)](https://plotly.com)
[![License](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)

> **Portfolio Project** — Quantifying purchasing power erosion in Egypt using World Bank macro data and CAPMAS wage statistics.

---

## 🎯 Key Finding

> **Nominal wages grew 262% since 2015, but real wages (inflation-adjusted) only improved 56%. The purchasing power gap is -56.9% — nominal wages buy 56.9% less than in 2015.**

---

## 📊 Dashboard

| Format | Link | Notes |
|--------|------|-------|
| **Interactive (offline)** | [`outputs/egypt_wages_dashboard_standalone.html`](outputs/egypt_wages_dashboard_standalone.html) | 4.6 MB — open in browser, works offline |
| **Static PDF** | [`outputs/egypt_wages_dashboard.pdf`](outputs/egypt_wages_dashboard.pdf) | GitHub renders natively |

> **To view interactive dashboard**: Download `egypt_wages_dashboard_standalone.html` and open in browser. For web deployment, enable GitHub Pages on the repo.

### Dashboard Preview
![Dashboard](outputs/egypt_wages_dashboard.png)

### Dashboard Panels
| Chart | Title | Insight |
|-------|-------|---------|
| **1** | Nominal vs Real Wages | Divergence shows inflation erosion |
| **2** | Inflation vs Real Wage Growth | Dual axis: bars=inflation, line=real growth |
| **3** | Cumulative Change Since 2015 | Nominal +262% vs Real +56% |
| **4** | Purchasing Power Gap | Red=loss, Green=gain |

---

## 🚀 Quick Start

```bash
# 1. Clone and enter
git clone <your-repo-url>
cd egypt-real-wages-vs-inflation

# 2. Install dependencies
pip install -r requirements.txt

# 3. Open notebook
jupyter lab notebooks/01_analysis.ipynb

# 4. Run all cells (Cell 7 fetches live World Bank data)
```

### Data Setup
The notebook uses:
- **World Bank API** (auto-fetched): inflation, GDP/capita, unemployment, CPI
- **CAPMAS wages** (`data/raw/capmas_wages.csv`) — pre-filled with sample data
- **CBE inflation** (`data/raw/cbe_inflation.xlsx`) — optional template

> Replace `data/raw/capmas_wages.csv` with official CAPMAS data for production use.

---

## 📁 Project Structure

```
egypt-real-wages-vs-inflation/
├── README.md
├── requirements.txt
├── .gitignore
├── data/
│   ├── raw/                     ← Original unmodified data
│   │   ├── capmas_wages.csv
│   │   └── cbe_inflation.xlsx
│   ├── processed/               ← Cleaned data
│   │   └── egypt_real_wages_analysis.csv
│   └── README.md                ← Sources, licenses, lineage
├── notebooks/
│   └── 01_analysis.ipynb        ← Complete analysis (9 steps)
├── outputs/                     ← Charts & dashboard screenshots
│   ├── egypt_wages_dashboard_standalone.html
│   ├── egypt_wages_dashboard.pdf
│   └── egypt_wages_dashboard.png   ← Add screenshot here
└── reports/
    └── project_report.md        ← Full documentation
```

---

## 📈 Analysis Pipeline (9 Steps)

| Step | Description |
|------|-------------|
| **1** | Define objective: purchasing power erosion 2000-2023 |
| **2** | Collect: WB API + local CAPMAS/CBE templates |
| **3** | Clean & prepare: merge, CPI reconstruction, real wage calc |
| **4** | Explore: summary stats, data quality checks |
| **5** | Analyze: erosion periods, correlation matrix |
| **6** | Interpret: key insights generation |
| **7** | Visualize: 4 individual Plotly charts |
| **8** | Export: CSV, SQL schema (template), Looker views (template) |
| **9** | **Generate interactive HTML dashboard** |

---

## 📊 Key Metrics (2000-2023)

| Metric | Value |
|--------|-------|
| Real Wage Change (2015 base) | **+56.4%** |
| Nominal Wage Change (2015 base) | **+262.5%** |
| Purchasing Power Gap | **-56.9%** |
| Average Annual Inflation | **9.2%** |
| Peak Inflation | **25.0% (2023)** |
| Years Real Growth < Inflation | **18 of 24** |

### Major Erosion Periods
| Period | Avg Inflation | Real Wage Growth | Gap |
|--------|---------------|------------------|-----|
| 2016-2017 (post-float) | 13.5% | -4.2% | -17.7 pp |
| 2022-2023 (global spike) | 20.0% | 12.3% | -7.7 pp |

---

## 🛠 Tech Stack

| Category | Tools |
|----------|-------|
| **Data** | pandas, numpy, wbgapi |
| **Viz** | plotly.graph_objects, plotly.subplots |
| **DB** | SQLAlchemy (PostgreSQL schema template) |
| **BI** | Looker (LookML template — untested) |
| **Export** | HTML, PDF, CSV |

---

## ⚠️ Notes

| Item | Status |
|------|--------|
| `sql/schema.sql` | Template — not executed on PostgreSQL |
| `sql/looker_views.lkml` | Template — requires Looker (not Looker Studio), untested |
| `data/raw/capmas_wages.csv` | Sample data — replace with official CAPMAS |
| `data/raw/cbe_inflation.xlsx` | Template — optional |

---

## ⚠️ Limitations

| Limitation | Mitigation |
|------------|------------|
| National averages hide sectoral variation | Add sector-level CAPMAS data |
| Informal sector (~60%) not captured | Supplement with HIECS household surveys |
| CPI reconstructed from WB inflation | Validate against official CBE CPI |
| Single base year (2015) | Implement chain-linking for longer horizons |

---

## 📄 License

- **Data**: World Bank (CC BY 4.0), CAPMAS (public statistics)
- **Code**: MIT License — see [LICENSE](LICENSE)

---

## 🔗 Related

- [Full Project Report](reports/project_report.md)
- [Data Documentation](data/README.md)
- [World Bank Data Catalog](https://datacatalog.worldbank.org/)
- [CAPMAS Official Statistics](https://www.capmas.gov.eg/)

---

*Generated from `notebooks/01_analysis.ipynb` — all cells executable end-to-end.*
