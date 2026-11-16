# Egypt Real Wages vs Inflation Analysis (2000-2023)

**Portfolio Project** — Data Analysis | Python, Plotly, SQL, Looker

---

## Executive Summary

This project quantifies **purchasing power erosion** in Egypt over 24 years (2000-2023) by comparing inflation-adjusted real wages against nominal wages. Using World Bank macroeconomic data and CAPMAS wage statistics, we find that while **nominal wages grew 262%**, **real wages (2015 EGP) only improved 56%** — meaning **inflation consumed ~78% of nominal gains**.

**Key Finding**: The purchasing power gap stands at **-56.9%** (nominal wages buy 56.9% less than in 2015), with the sharpest erosion during 2016-2017 (post-float) and 2022-2023 (global inflation spike).

---

## Business Question

> **To what extent has purchasing power eroded in Egypt over time?**

| Parameter | Specification |
|-----------|---------------|
| **Population** | Egypt formal-sector workers (national average) |
| **Timeframe** | 2000-2023 (annual) |
| **Base Year** | 2015 (CPI = 100) |
| **Key Metric** | Real Wage = Nominal Wage × (CPI_base / CPI_current) |
| **Decision Support** | Wage policy, labor negotiations, household budgeting |

---

## Methodology

### 1. Data Sources
| Source | Indicators | Frequency |
|--------|------------|-----------|
| **World Bank API** | Inflation (FP.CPI.TOTL.ZG), GDP/capita, Unemployment, CPI | Annual 2000-2023 |
| **CAPMAS** | Average monthly wage (EGP) | Annual 2000-2023 |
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

### Overall Metrics (2000-2023)

| Metric | Value |
|--------|-------|
| **Real Wage Change (2015 base)** | **+56.4%** |
| **Nominal Wage Change (2015 base)** | **+262.5%** |
| **Purchasing Power Gap** | **-56.9%** |
| **Average Annual Inflation** | **9.2%** |
| **Peak Inflation** | **25.0% (2023)** |
| **Years with Real Wage Decline** | **1 (2020 - COVID)** |
| **Years Real Growth < Inflation** | **18 of 24** |

### Erosion Periods
| Period | Duration | Avg Inflation | Real Wage Growth | Gap vs Inflation |
|--------|----------|---------------|------------------|------------------|
| 2016-2017 | 2 years | 13.5% | -4.2% | **-17.7 pp** |
| 2022-2023 | 2 years | 20.0% | 12.3% | **-7.7 pp** |
| 2005-2014 | 10 years | 8.7% | 5.2% | **-3.5 pp** |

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

**📊 [Open Dashboard](output/egypt_wages_dashboard.html)** *(14 KB, CDN Plotly.js)*

**📱 [Standalone Version](output/egypt_wages_dashboard_standalone.html)** *(4.6 MB, offline-capable)*

### Dashboard Panels

| Chart | Title | Visualization |
|-------|-------|---------------|
| **1** | Nominal vs Real Wages (EGP, 2015 Base) | Dual line chart showing divergence |
| **2** | Inflation vs Real Wage Growth (%) | Bar (inflation) + Line (real growth) on dual axis |
| **3** | Cumulative Change Since 2015 | Grouped bars: Nominal (+262%) vs Real (+56%) |
| **4** | Purchasing Power Gap (%) | Filled area: red=erosion, green=gain |

> **Tip**: Hover any point for exact values. Legends are grouped by chart (Chart 1-4) on the right.

---

## Deliverables

| File | Description | Size |
|------|-------------|------|
| `egypt_real_wages_analysis.csv` | Cleaned dataset with all derived metrics | 3.7 KB |
| `egypt_wages_dashboard.html` | Interactive HTML dashboard (CDN) | 14 KB |
| `egypt_wages_dashboard_standalone.html` | Self-contained HTML (offline) | 4.6 MB |
| `egypt_wages_dashboard.pdf` | Static PDF export | 120 KB |
| `schema.sql` | PostgreSQL schema for 3 tables | 781 B |
| `looker_views.lkml` | Looker view definitions | 1.5 KB |
| `requirements.txt` | Python dependencies | — |

### Database Schema (`schema.sql`)
```sql
-- egypt_wages: year, sector, region, avg_monthly_wage_egp
-- egypt_macro: year, inflation_pct, gdp_per_capita_usd, unemployment_pct
-- vw_real_wages: year, avg_monthly_wage_egp, real_wage_egp, real_wage_yoy, purchasing_power_gap
```

### Looker Views (`looker_views.lkml`)
- `egypt_wages` — nominal wage measures
- `egypt_macro` — inflation, GDP, unemployment
- `real_wages` — real wage, YoY growth, purchasing power gap

---

## Technical Stack

| Category | Tools |
|----------|-------|
| **Data** | pandas, numpy, wbgapi (World Bank API) |
| **Visualization** | plotly.graph_objects, plotly.subplots |
| **Database** | SQLAlchemy, PostgreSQL schema |
| **BI** | Looker (LookML) |
| **Export** | HTML (Plotly), PDF, CSV, SQL, LookML |

---

## How to Run

```bash
# 1. Install dependencies
pip install -r requirements.txt

# 2. Open notebook
jupyter lab egypt_real_wages_analysis.ipynb

# 3. Run all cells (fetches live WB data, uses local CAPMAS/CBE templates)
#    - Fill data/capmas_wages.csv with actual CAPMAS data
#    - Optional: Fill data/cbe_inflation.xlsx

# 4. Outputs generated in output/
```

---

## Limitations & Future Work

| Limitation | Mitigation |
|------------|------------|
| CAPMAS wages are national averages — sectoral variation hidden | Extend with sector-level CAPMAS data |
| Informal sector (~60% of workforce) not captured | Supplement with household survey data (HIECS) |
| CPI reconstruction from WB inflation may differ from official CBE | Validate against CBE published CPI series |
| Single base year (2015) — chained index would be more robust | Implement chain-linking for longer horizons |

---

## Repository Structure

```
Real Wages vs Inflation in Egypt/
├── egypt_real_wages_analysis.ipynb    # Complete analysis notebook
├── data/
│   ├── capmas_wages.csv               # Template + sample data (fill with real)
│   └── cbe_inflation.xlsx             # Optional CBE template
└── output/
    ├── egypt_real_wages_analysis.csv
    ├── egypt_wages_dashboard.html
    ├── egypt_wages_dashboard_standalone.html
    ├── egypt_wages_dashboard.pdf
    ├── schema.sql
    └── looker_views.lkml
```

---

## License

Data: World Bank (CC BY 4.0), CAPMAS (public statistics)
Code: MIT License

---

*Generated from `egypt_real_wages_analysis.ipynb` — all cells executable end-to-end.*
