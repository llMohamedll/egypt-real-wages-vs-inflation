# Egypt Real Wages vs Inflation Analysis (2000-2025)

[![Python](https://img.shields.io/badge/Python-3.9+-blue.svg)](https://python.org)
[![Jupyter](https://img.shields.io/badge/Jupyter-Notebook-orange.svg)](https://jupyter.org)
[![Plotly](https://img.shields.io/badge/Plotly-Interactive-3F4F75.svg)](https://plotly.com)
[![License](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)

> **Portfolio Project (Data Template)** — Framework for quantifying purchasing power erosion in Egypt using World Bank macro data and CAPMAS wage statistics.
> 
> ⚠️ **Current wage data is SAMPLE/placeholder** — Replace `data/raw/capmas_wages.csv` with official CAPMAS bulletins before drawing conclusions.

---

## 🎯 Key Finding (with Sample Data)

> **Using placeholder data**: Nominal wages grew ~262% since 2015, but real wages (inflation-adjusted) only improved ~56%. The purchasing power gap is ~-57% — inflation eroded ~57% of nominal gains.
> 
> **With real CAPMAS data**: Expect different results. Official 2023 wage growth was 16.8% (4,284 → 5,005 EGP/month). Real wages likely declined post-2016 float and during 2022-2023 inflation spike.

---

## 📊 Dashboard

| Format | Link | Notes |
|--------|------|-------|
| **Interactive (offline)** | [`outputs/egypt_wages_dashboard_standalone.html`](outputs/egypt_wages_dashboard_standalone.html) | ~14 KB — open in browser, works offline |
| **Static PDF** | [`outputs/egypt_wages_dashboard.pdf`](outputs/egypt_wages_dashboard.pdf) | GitHub renders natively |

> **To view interactive dashboard**: Download `egypt_wages_dashboard_standalone.html` and open in browser. For web deployment, enable GitHub Pages on the repo.

### Dashboard Panels (Chart 1-4)
| Chart | Title | Insight |
|-------|-------|---------|
| **1** | Nominal vs Real Wages | Divergence shows inflation erosion |
| **2** | Inflation vs Real Wage Growth | Dual axis: bars=inflation, line=real growth |
| **3** | Cumulative Change Since 2015 | Nominal +% vs Real +% |
| **4** | Purchasing Power Gap | Red=loss, Green=gain |

---

## 🚀 Quick Start

```bash
# 1. Clone and enter
git clone https://github.com/YOUR_USERNAME/egypt-real-wages-vs-inflation.git
cd egypt-real-wages-vs-inflation

# 2. Install dependencies
pip install -r requirements.txt

# 3. REPLACE SAMPLE DATA WITH OFFICIAL CAPMAS DATA
#    Edit data/raw/capmas_wages.csv with real average monthly wages (EGP)

# 4. Open notebook
jupyter lab notebooks/01_analysis.ipynb

# 5. Run all cells (Cell 7 fetches live World Bank data)
```

### Data Setup
The notebook uses:
- **World Bank API** (auto-fetched): inflation, GDP/capita, unemployment, CPI
- **CAPMAS wages** (`data/raw/capmas_wages.csv`) — **REPLACE with official data**
- **CBE inflation** (`data/raw/cbe_inflation.xlsx`) — optional template

> **Critical**: Replace `data/raw/capmas_wages.csv` with official CAPMAS bulletin data before running for real analysis.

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
│   │   ├── capmas_wages.csv     ← REPLACE with official CAPMAS data
│   │   └── cbe_inflation.xlsx   ← Optional CBE template
│   ├── processed/               ← Cleaned data (auto-generated)
│   │   └── egypt_real_wages_analysis.csv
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
| **1** | Define objective: purchasing power erosion 2000-2025 |
| **2** | Collect: WB API + local CAPMAS/CBE templates |
| **3** | Clean & prepare: merge, CPI reconstruction, real wage calc |
| **4** | Explore: summary stats, data quality checks |
| **5** | Analyze: erosion periods, correlation matrix |
| **6** | Interpret: key insights generation |
| **7** | Visualize: 4 individual Plotly charts |
| **8** | Export: CSV, dashboard (HTML + PDF), individual charts |
| **9** | Summary & documentation |

---

## 📊 Expected Metrics (After Real Data)

| Metric | Expected Range (Post-Real-Data) |
|--------|----------------------------------|
| Real Wage Change (2015 base) | Likely negative post-2016 |
| Nominal Wage Change (2015 base) | ~200-300% |
| Purchasing Power Gap | Negative (erosion) |
| Average Annual Inflation | 9-12% |
| Peak Inflation | 25%+ (2023) |

### Known Erosion Periods (from literature)
| Period | Driver | Expected Impact |
|--------|--------|-----------------|
| 2016-2017 | Currency float | Sharp real wage decline |
| 2020 | COVID-19 | Temporary disruption |
| 2022-2023 | Global inflation + local factors | Severe erosion |

---

## 🛠 Tech Stack

| Category | Tools |
|----------|-------|
| **Data** | pandas, numpy, wbgapi |
| **Viz** | plotly.graph_objects, plotly.subplots |
| **Export** | HTML, PDF, CSV |

---

## ⚠️ Notes & Limitations

| Item | Status |
|------|--------|
| `data/raw/capmas_wages.csv` | **SAMPLE DATA** — replace with official CAPMAS bulletins |
| `data/raw/cbe_inflation.xlsx` | Template — optional |
| World Bank API | Auto-fetched at runtime (inflation, GDP, unemployment) |

### Limitations (to address with real data)
| Limitation | Mitigation |
|------------|------------|
| National averages hide sectoral variation | Add sector-level CAPMAS data |
| Informal sector (~60%) not captured | Supplement with HIECS household surveys |
| CPI reconstructed from WB inflation | Validate against official CBE CPI |
| Single base year (2015) | Implement chain-linking for longer horizons |
| Data only to 2023 | Extend to 2024-2025 when available |

---

## 📄 License

MIT License — see [LICENSE](LICENSE)

**Data Sources**:
- World Bank: CC BY 4.0
- CAPMAS: Public statistics (verify current terms)
- CBE: Public statistics (verify current terms)

---

## 🔗 Related

- [Full Project Report](reports/project_report.md)
- [Data Documentation](data/README.md)
- [World Bank Data Catalog](https://datacatalog.worldbank.org/)
- [CAPMAS Official Statistics](https://www.capmas.gov.eg/)

---

## 📝 To-Do for Production Use

- [ ] Replace `data/raw/capmas_wages.csv` with official CAPMAS annual bulletin data (2000-2025)
- [ ] Add 2024-2025 wage data when published
- [ ] Validate CPI against CBE official series
- [ ] Extend analysis to 2025
- [ ] Add sectoral breakdown if data available

---

*Generated from `notebooks/01_analysis.ipynb` — all cells executable end-to-end. Replace sample data before relying on results.*
