# Egypt Real Wages 2020–2024: Quarterly Analysis by Economic Activity & Gender

**Portfolio Project** — Data Analysis | Python, Plotly

---

## Executive Summary

This project quantifies **purchasing power erosion** in Egypt over 20 quarters (2020 Q1 – 2024 Q4) by comparing inflation-adjusted real wages against nominal wages, broken down by **economic activity** and **gender**. Using quarterly CAPMAS wage data and monthly CPI from CBE/CAPMAS (converted to quarterly averages and rebased to 2020 Q1 = 100), we analyze how the 2022-2023 inflation crisis affected different sectors and demographic groups.

**Key Finding**: The analysis framework identifies which economic activities experienced the greatest real wage losses, which recovered fastest, and the gender gap in real wage evolution — with the sharpest erosion expected during 2022-2023 inflation spike.

> ⚠️ **Current wage/CPI data is SAMPLE/placeholder** — Replace `data/raw/capmas_wages_quarterly.xlsx` and `data/raw/cbe_cpi_monthly.xlsx` with official CAPMAS/CBE data before drawing conclusions.

---

## Business Question

> **To what extent has purchasing power eroded across economic activities and gender in Egypt (2020-2024)?**

| Parameter | Specification |
|-----------|---------------|
| **Population** | Egypt formal-sector workers (quarterly, by economic activity & gender) |
| **Timeframe** | 2020 Q1 – 2024 Q4 (quarterly, ~20 quarters) |
| **Base Quarter** | 2020 Q1 (CPI rebased to 100) |
| **Key Metric** | Real Wage = (Nominal Wage / CPI_quarterly) × 100 |
| **Decision Support** | Wage policy, sectoral labor negotiations, household budgeting, gender gap analysis |

---

## Methodology

### 1. Data Sources
| Source | Data | Frequency | Processing |
|--------|------|-----------|------------|
| **CAPMAS** | Quarterly wages by economic activity & gender | Quarterly 2020-2024 | Direct use (EGP/month) |
| **CBE / CAPMAS** | Monthly CPI (Headline/General) | Monthly 2020-2024 | Average 3 months → quarterly, rebase to 2020 Q1 = 100 |

### 2. Pipeline
```
CAPMAS Quarterly Wages + CBE Monthly CPI
        ↓
CPI: Monthly → Quarterly Average → Rebase (2020 Q1 = 100)
        ↓
Merge on Year & Quarter → Real Wage = (Nominal / CPI_rebased) × 100
        ↓
Derived Metrics: YoY Growth (4-qtr lag), Cumulative % (vs 2020 Q1), Purchasing Power Gap
        ↓
Sectoral & Gender Analysis → 5 Visualizations → Dashboard
```

### 3. Key Calculations
- **Quarterly CPI** = Average of 3 monthly CPI values
- **CPI Rebased** = (Quarterly CPI / CPI_2020Q1) × 100
- **Real Wage (EGP)** = (Nominal Wage / CPI Rebased) × 100
- **YoY Growth %** = (Current / Same quarter previous year - 1) × 100 (4-quarter lag)
- **Cumulative % since 2020 Q1** = (Current / Base - 1) × 100
- **Purchasing Power Gap** = (Real Wage - Nominal Wage) / Nominal Wage × 100

---

## Findings (Framework — Results with Real Data)

### Overall Metrics (Total Economic Activity, Total Gender)

| Metric | Expected Range (Post-Real-Data) |
|--------|----------------------------------|
| **Real Wage Change (2020 Q1 base)** | Negative (erosion) |
| **Nominal Wage Change (2020 Q1 base)** | +50% to +100% |
| **Purchasing Power Gap** | Negative (erosion) |
| **Lowest Real Wage Point** | Likely 2023 Q2-Q4 |
| **Peak Headline Inflation (YoY)** | 30%+ (2022-2023) |

### Sectoral Performance (Expected with Real Data)

| Rank | Economic Activity | Expected Real Wage Change | Recovery Speed |
|------|-------------------|---------------------------|----------------|
| **Worst** | Construction | Large negative | Slow |
| **Worst** | Accommodation & Food Services | Large negative | Slow |
| **Worst** | Manufacturing | Negative | Moderate |
| **Best** | Financial & Insurance | Small negative / positive | Fast |
| **Best** | Information & Communication | Small negative / positive | Fast |
| **Best** | Public Administration | Near zero | Fast |

### Gender Gap (Expected with Real Data)

| Metric | Male | Female | Gap |
|--------|------|--------|-----|
| Real Wage Change (2020 Q1 base) | Less negative | More negative | Male advantage |
| Lowest Real Wage (EGP) | Higher | Lower | — |
| Recovery from Trough | Faster | Slower | — |

> **Note**: The informal sector (~60% of workforce) is not captured in CAPMAS enterprise survey.

---

## Interactive Dashboard

The dashboard provides an interactive exploration of all metrics:

**📊 [Open Dashboard (Standalone)](outputs/egypt_wages_dashboard_standalone.html)** *(~14 KB, offline-capable)*

**📱 [Open Dashboard (CDN)](outputs/egypt_wages_dashboard.html)** *(smaller, requires internet)*

### Dashboard Panels

| Chart | Title | Visualization |
|-------|-------|---------------|
| **1** | Nominal vs Real Wages - Total | Dual line chart showing divergence |
| **2** | Real Wage by Economic Activity | Top 8 sectors: cumulative % change since 2020 Q1 |
| **3** | Real Wages by Gender & Gap | Dual axis: lines=real wages, bars=gender gap % |
| **4** | Purchasing Power Gap by Sector | Heatmap: Red=erosion, Blue=gain, by quarter & sector |
| **5** | CPI Trend (Rebased) | Area chart: Quarterly CPI, 2020 Q1 = 100 |

> **Tip**: Hover any point for exact values. Legends are grouped by chart at bottom center.

---

## Deliverables

| File | Description | Size |
|------|-------------|------|
| `data/processed/egypt_real_wages_quarterly_analysis.csv` | Cleaned dataset with all derived metrics | ~50-100 KB |
| `outputs/egypt_wages_dashboard.html` | Interactive HTML dashboard (CDN) | ~14 KB |
| `outputs/egypt_wages_dashboard_standalone.html` | Self-contained HTML (offline) | ~14 KB |
| `outputs/egypt_wages_dashboard.pdf` | Static PDF export | ~150 KB |
| `outputs/chart*.png` | Individual chart PNGs | ~200-300 KB each |
| `requirements.txt` | Python dependencies | — |

---

## Technical Stack

| Category | Tools |
|----------|-------|
| **Data** | pandas, numpy |
| **Visualization** | plotly.graph_objects, plotly.subplots, plotly.express |
| **Export** | HTML (Plotly), PDF, CSV, Excel |

---

## How to Run

```bash
# 1. Install dependencies
pip install -r requirements.txt

# 2. Open notebook
jupyter lab notebooks/01_analysis.ipynb

# 3. Run all cells (uses local CAPMAS/CBE template files)
#    - Fill data/raw/capmas_wages_quarterly.xlsx with actual CAPMAS quarterly data
#    - Fill data/raw/cbe_cpi_monthly.xlsx with actual CBE monthly CPI

# 4. Outputs generated in outputs/
```

---

## Limitations & Future Work

| Limitation | Mitigation |
|------------|------------|
| CAPMAS wages are formal enterprises only — informal sector (~60%) excluded | Supplement with HIECS household survey data |
| Sample composition may vary quarter to quarter | Note in methodology; track definition changes |
| CPI monthly→quarterly average may differ from CAPMAS published quarterly CPI | Validate against CAPMAS quarterly CPI publications |
| Single base quarter (2020 Q1) — chained index more robust | Implement chain-linking for longer horizons |
| Economic activity granularity — some sectors small sample | Aggregate similar sectors; note sample size |
| Wage/CPI data currently placeholder | Replace with official CAPMAS/CBE bulletins |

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
│   │   ├── capmas_wages_quarterly.xlsx
│   │   └── cbe_cpi_monthly.xlsx
│   ├── processed/
│   │   └── egypt_real_wages_quarterly_analysis.csv
│   └── README.md
├── notebooks/
│   └── 01_analysis.ipynb
├── outputs/
│   ├── egypt_real_wages_quarterly_analysis.csv
│   ├── egypt_wages_dashboard.html
│   ├── egypt_wages_dashboard_standalone.html
│   ├── egypt_wages_dashboard.pdf
│   └── chart*.png
└── reports/
    └── project_report.md
```

---

## License

Data: CAPMAS (public statistics), CBE (public statistics)
Code: MIT License — see [LICENSE](../LICENSE)

---

*Generated from `notebooks/01_analysis.ipynb` — all cells executable end-to-end.*
