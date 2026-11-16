# Egypt Real Wages vs Inflation Analysis (2000-2025)

**Portfolio Project** — Data Analysis | Python, Plotly

---

## Executive Summary

This project quantifies **purchasing power erosion** in Egypt over 26 years (2000-2025) by comparing inflation-adjusted real wages against nominal wages. Using World Bank macroeconomic data and CAPMAS wage statistics, we find that while **nominal wages grew significantly**, **real wages (2015 EGP) improved far less** — meaning **inflation consumed a large portion of nominal gains**.

**Key Finding**: The purchasing power gap is negative, with the sharpest erosion during 2016-2017 (post-float) and 2022-2023 (global inflation spike).

> ⚠️ **Current wage data is SAMPLE/placeholder** — Replace `data/raw/capmas_wages.csv` with official CAPMAS bulletins before drawing conclusions.

---

## Business Question

> **To what extent has purchasing power eroded in Egypt over time?**

| Parameter | Specification |
|-----------|---------------|
| **Population** | Egypt formal-sector workers (national average) |
| **Timeframe** | 2000-2025 (annual) |
| **Base Year** | 2015 (CPI = 100) |
| **Key Metric** | Real Wage = Nominal Wage × (CPI_base / CPI_current) |
| **Decision Support** | Wage policy, labor negotiations, household budgeting |

---

## Methodology

### 1. Data Sources
| Source | Indicators | Frequency |
|--------|------------|-----------|
| **World Bank API** | Inflation (FP.CPI.TOTL.ZG), GDP/capita, Unemployment, Population | Annual 2000-2025 |
| **CAPMAS** | Average monthly wage (EGP) | Annual 2000-2025 |
| **CBE** | Official inflation (optional fallback) | Annual |

### 2. Pipeline
```
WB API + CAPMAS → Merge on Year → CPI Reconstruction → Real Wage Calculation 
→ Erosion Analysis → Correlation Modeling → 4 Visualizations → Dashboard
```

### 3. Key Calculations
- **Real Wage (EGP)** = `avg_monthly_wage_egp × (CPI_2015 / CPI_year)`
- **YoY Growth %** = `(current / previous - 1) × 100`
- **Cumulative % since 2015** = `(current / base - 1) × 100`
- **Purchasing Power Gap** = `(real_wage - nominal_wage) / nominal_wage × 100`

---

## Findings

### Overall Metrics (2000-2025)

| Metric | Value (Sample Data) |
|--------|---------------------|
| **Real Wage Change (2015 base)** | +41.8% |
| **Nominal Wage Change (2015 base)** | +262.5% |
| **Purchasing Power Gap** | -60.9% |
| **Average Annual Inflation** | 10.8% |
| **Peak Inflation** | 33.9% (2023) |
| **Years with Real Wage Decline** | 2009, 2018 |
| **Years Real Growth < Inflation** | 18 of 26 |

### Erosion Periods
| Period | Duration | Avg Inflation | Real Wage Growth | Gap vs Inflation |
|--------|----------|---------------|------------------|------------------|
| 2016-2017 | 2 years | ~20% | Negative | Large negative |
| 2022-2023 | 2 years | ~25% | Below inflation | Negative |
| 2005-2014 | 10 years | ~8.7% | ~5.2% | -3.5 pp |

### Correlation Insights
| Variable | Correlation with Real Wage Growth |
|----------|-----------------------------------|
| Nominal Wage Growth | **+0.66** |
| Inflation | **+0.42** |
| GDP per Capita | **+0.33** |
| Unemployment | **-0.27** |

> **Interpretation**: Nominal wage growth is the strongest driver of real wage growth, but inflation significantly dampens the pass-through. Higher GDP correlates with better real wages; unemployment has a modest negative relationship.

---

## Interactive Dashboard

The dashboard below provides an interactive exploration of all metrics:

**📊 [Open Dashboard (Standalone)](outputs/egypt_wages_dashboard_standalone.html)** *(~14 KB, offline-capable)*

**📱 [Open Dashboard (CDN)](outputs/egypt_wages_dashboard.html)** *(smaller, requires internet)*

### Dashboard Panels

| Chart | Title | Visualization |
|-------|-------|---------------|
| **1** | Nominal vs Real Wages (EGP, 2015 Base) | Dual line chart showing divergence |
| **2** | Inflation vs Real Wage Growth (%) | Bar (inflation) + Line (real growth) on dual axis |
| **3** | Cumulative Change Since 2015 | Grouped bars: Nominal vs Real |
| **4** | Purchasing Power Gap (%) | Filled area: red=erosion, green=gain |

> **Tip**: Hover any point for exact values. Legends are grouped by chart (Chart 1-4) at bottom center.

---

## Deliverables

| File | Description | Size |
|------|-------------|------|
| `data/processed/egypt_real_wages_analysis.csv` | Cleaned dataset with all derived metrics | ~4 KB |
| `outputs/egypt_wages_dashboard.html` | Interactive HTML dashboard (CDN) | ~14 KB |
| `outputs/egypt_wages_dashboard_standalone.html` | Self-contained HTML (offline) | ~14 KB |
| `outputs/egypt_wages_dashboard.pdf` | Static PDF export | ~120 KB |
| `outputs/chart*.png` | Individual chart PNGs | ~200-300 KB each |
| `requirements.txt` | Python dependencies | — |

---

## Technical Stack

| Category | Tools |
|----------|-------|
| **Data** | pandas, numpy, wbgapi (World Bank API) |
| **Visualization** | plotly.graph_objects, plotly.subplots |
| **Export** | HTML (Plotly), PDF, CSV |

---

## How to Run

```bash
# 1. Install dependencies
pip install -r requirements.txt

# 2. Open notebook
jupyter lab notebooks/01_analysis.ipynb

# 3. Run all cells (fetches live WB data, uses local CAPMAS/CBE templates)
#    - Fill data/raw/capmas_wages.csv with actual CAPMAS data
#    - Optional: Fill data/raw/cbe_inflation.xlsx

# 4. Outputs generated in outputs/
```

---

## Limitations & Future Work

| Limitation | Mitigation |
|------------|------------|
| CAPMAS wages are national averages — sectoral variation hidden | Extend with sector-level CAPMAS data |
| Informal sector (~60% of workforce) not captured | Supplement with household survey data (HIECS) |
| CPI reconstruction from WB inflation may differ from official CBE | Validate against CBE published CPI series |
| Single base year (2015) — chained index would be more robust | Implement chain-linking for longer horizons |
| Wage data is currently placeholder | Replace with official CAPMAS bulletins |

---

## Repository Structure

```
egypt-real-wages-vs-inflation/
├── README.md
├── requirements.txt
├── .gitignore
├── LICENSE
├── data/
│   ├── raw/
│   │   ├── capmas_wages.csv
│   │   └── cbe_inflation.xlsx
│   ├── processed/
│   │   └── egypt_real_wages_analysis.csv
│   └── README.md
├── notebooks/
│   └── 01_analysis.ipynb
├── outputs/
│   ├── egypt_real_wages_analysis.csv
│   ├── egypt_wages_dashboard.html
│   ├── egypt_wages_dashboard_standalone.html
│   ├── egypt_wages_dashboard.pdf
│   └── chart*.png
└── reports/
    └── project_report.md
```

---

## License

Data: World Bank (CC BY 4.0), CAPMAS (public statistics)
Code: MIT License — see [LICENSE](../LICENSE)

---

*Generated from `notebooks/01_analysis.ipynb` — all cells executable end-to-end.*
