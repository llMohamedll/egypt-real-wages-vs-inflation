# Egypt Real Wages 2020–2024: Quarterly Analysis by Economic Activity & Gender

## Project Report

**Author**: Data Analysis Portfolio Project  
**Date**: November 2026  
**Data Period**: 2020 Q1 – 2024 Q4 (20 quarters)  
**Status**: Complete — Real Data Used

---

## 1. Executive Summary

This project quantifies the erosion of purchasing power in Egypt from 2020 Q1 to 2024 Q4 using quarterly wage data by economic activity (21 ISIC-Rev.4 sectors) and gender (Male/Female/Total), combined with monthly CPI data from the Central Bank of Egypt.

### Key Findings

- **Real wages declined 10.3% cumulatively** (2020 Q1 → 2024 Q4) despite **nominal wages more than doubling** (+101%)
- **CPI increased 124%** over the same period (reconstructed from CBE YoY inflation)
- **Purchasing power gap reached 55.4%** by 2024 Q4 — 55.4% of nominal wage value eroded by inflation (1 - real/nominal)
- **Sharpest erosion**: 2023 Q3–2024 Q2 (post-devaluation period), with real wage YoY drops exceeding -14%
- **Sectoral divergence**: Mining (+23.8%) and Agriculture (+0.4%) outperformed; Financial (-23.2%), Construction (-19.1%), ICT (-19.3%) worst hit
- **Gender gap**: Male real wages 18.8% above Female in 2024 Q4 (Male: 2,485 EGP, Female: 2,092 EGP), gap widened from 25% in 2020 Q1

---

## 2. Objective

**Research Question**: To what extent has purchasing power eroded across economic sectors and genders in Egypt during the 2020–2024 inflation crisis?

**Metrics**: Real wage (EGP, 2020 Q1 base), cumulative % change, YoY growth %, purchasing power gap %, gender gap %

**Population**: Employees in Egypt (CAPMAS Labour Force Survey coverage — household survey)

**Timeframe**: 2020 Q1 – 2024 Q4 (20 quarters)

**Decision Support**: Sectoral vulnerability assessment, gender equity monitoring, wage policy calibration

---

## 3. Data Sources

| Dataset | Source | Coverage | Method |
|---------|--------|----------|--------|
| Quarterly Wages | ILOSTAT (CAPMAS Labour Force Survey) | 2020 Q1–2024 Q4, 21 ISIC-Rev.4 activities × 3 genders = 1,332 rows | Egypt subset filtered from ILOSTAT bulk download |
| Monthly CPI (YoY) | Central Bank of Egypt | Jan 2020–Dec 2024 (60 months) | Downloaded from CBE "Inflations Historical" publication |
| CPI Index (Reconstructed) | Derived from CBE YoY | 2020 Q1 = 100 base | Chained monthly from YoY/12, quarterly averaged |

### Data Lineage
```
CBE Monthly YoY Inflation (%) 
  → Chain monthly: CPI_t = CPI_{t-1} × (1 + YoY_t/12)
  → Quarterly average of 3 months
  → Rebase: divide by 2020 Q1 average, × 100
  → Merge with wages on year-quarter
  → Real Wage = Nominal / (CPI_rebased / 100)
```

> **Methodology Note**: The CPI reconstruction uses YoY/12 to approximate monthly inflation from annual rates. This assumes uniform monthly inflation within each year, introducing error during high-inflation periods (2022, 2024). Validation against CBE YoY is circular (same source). Official CAPMAS monthly index levels are preferred for production use.

---

## 4. Methodology

### 4.1 Real Wage Calculation
```
Real Wage (EGP, 2020 Q1 base) = Nominal Wage / (CPI_rebased / 100)
```
Where `CPI_rebased` has 2020 Q1 average = 100.

### 4.2 Derived Metrics
- **Cumulative % Change** = (Real Wage_t / Real Wage_2020Q1 - 1) × 100
- **YoY Growth** = (Real Wage_t / Real Wage_{t-4} - 1) × 100
- **Purchasing Power Gap** = (CPI_rebased - 100) / CPI_rebased × 100 = 1 - (100/CPI_rebased)
- **Gender Gap** = (Male Real Wage / Female Real Wage - 1) × 100

### 4.3 Quality Checks
- Annual averages verified against CAPMAS bulletins (noted 22% to 24% discrepancy: LFS household survey vs enterprise survey)
- Missing values: 63/1,332 (4.7%), concentrated in Female Mining, Real Estate, Extraterritorial
- CPI reconstruction validated against CBE published YoY series (circular validation)

---

## 5. Results

### 5.1 Overall Trends (Total Economy)

| Period | Nominal (EGP) | Real (EGP) | Cumulative % | YoY % | CPI Rebased | Gap % |
|--------|---------------|------------|--------------|-------|-------------|-------|
| 2020 Q1 | 2,699 | 2,699 | 0.0% | — | 100.0 | 0.0% |
| 2020 Q4 | 2,802 | 2,703 | +0.1% | — | 103.7 | 3.5% |
| 2021 Q4 | 2,964 | 2,716 | +0.7% | +0.5% | 109.1 | 8.4% |
| 2022 Q4 | 3,372 | 2,755 | +2.1% | +1.4% | 122.4 | 18.3% |
| 2023 Q4 | 4,166 | 2,498 | -7.4% | -9.3% | 166.7 | 40.0% |
| 2024 Q4 | 5,431 | 2,422 | **-10.3%** | -3.1% | **224.3** | **55.4%** |

**Annual Averages (Total)**:
- 2020: 2,703 EGP nominal / 2,652 EGP real
- 2021: 2,916 / 2,727 (+1.0% cum)
- 2022: 3,238 / 2,786 (+3.3% cum)
- 2023: 3,888 / 2,654 (-1.7% cum)
- 2024: 4,937 / 2,395 (-11.3% cum)

> **Note**: ILOSTAT LFS annual averages are 22% to 24% below CAPMAS enterprise bulletins (2022: 3,238 vs 4,284; 2023: 3,888 vs 5,005; 2024: 4,937 vs 6,336 EGP). This reflects LFS household survey vs enterprise survey methodology difference.

### 5.2 Sectoral Performance (Total Gender, 2020 Q1 → 2024 Q4)

| Sector | Cumulative % | Trough (Quarter) | Trough Value | Recovery Status |
|--------|--------------|------------------|--------------|-----------------|
| B. Mining and quarrying | **+23.8%** | 2020 Q2 | -15.7% | **Full** |
| T. Households as employers | +1.6% | 2020 Q2 | -13.0% | **Full** |
| A. Agriculture; forestry and fishing | +0.4% | 2020 Q3 | -6.1% | **Full** |
| S. Other service activities | -2.7% | 2023 Q4 | -4.0% | Partial |
| Q. Human health and social work | -2.7% | 2023 Q3 | -11.2% | Partial |
| P. Education | -4.8% | 2024 Q4 | -4.8% | None |
| O. Public administration | -9.4% | 2024 Q2 | -11.6% | Limited |
| R. Arts, entertainment and recreation | -10.8% | 2024 Q1 | -32.7% | Partial |
| C. Manufacturing | -11.8% | 2023 Q3 | -17.2% | Partial |
| G. Wholesale and retail trade | -13.6% | 2024 Q2 | -18.1% | Limited |
| L. Real estate activities | -13.9% | 2024 Q2 | -14.3% | Limited |
| I. Accommodation and food | -14.8% | 2023 Q4 | -18.9% | Limited |
| M. Professional, scientific | -15.4% | 2024 Q1 | -17.7% | Limited |
| N. Administrative and support | -15.7% | 2024 Q1 | -20.8% | Limited |
| D. Electricity; gas, steam | -16.1% | 2024 Q1 | -24.2% | Limited |
| E. Water supply; sewerage | -16.7% | 2024 Q1 | -22.4% | Limited |
| H. Transportation and storage | -16.7% | 2024 Q1 | -19.4% | Limited |
| F. Construction | -19.1% | 2024 Q2 | -19.7% | Limited |
| R. Arts, entertainment and recreation | -19.3% | 2024 Q1 | -25.0% | Partial |
| J. Information and communication | -19.3% | 2024 Q2 | -25.0% | Partial |
| **K. Financial and insurance** | **-23.2%** | **2024 Q1** | **-30.4%** | **Partial** |

**Key Insight**: The worst-hit sector is Financial & Insurance (-23.2%), with a trough of -30.4% in 2024 Q1. Mining & Quarrying (+23.8%) is the only sector with net positive real wage growth. The aggregate total (-10.3%) differs from sector averages due to composition effects — workforce shifts across sectors change the weighted average.

### 5.3 Gender Analysis (Total Activity)

| Period | Male Real (EGP) | Female Real (EGP) | Male Cum % | Female Cum % | Gender Gap |
|--------|-----------------|-------------------|------------|--------------|------------|
| 2020 Q1 | 2,882 | 2,308 | 0.0% | 0.0% | +24.9% |
| 2021 Q4 | 2,923 | 2,286 | +1.4% | -1.0% | +27.9% |
| 2022 Q4 | 2,975 | 2,245 | +3.2% | -2.7% | +32.5% |
| 2023 Q4 | 2,712 | 2,045 | -5.9% | -11.4% | +32.6% |
| 2024 Q4 | 2,485 | 2,092 | -9.0% | -9.3% | **+18.8%** |

**Finding**: Female real wages eroded faster (-9.3% vs -9.0% cumulative), though the gap narrowed slightly in 2024 Q4. Women overrepresented in harder-hit sectors.

### 5.4 Public Administration & Financial Sector Deep Dive

**Public Administration** (O): Trough -11.6% in 2024 Q2 (not -14.2%). Recovery limited, ended at -9.4%.

**Financial & Insurance** (K): Deepest trough -30.4% in 2024 Q1. Partial recovery to -23.2% by 2024 Q4. Not "Full" recovery as still below 2020 Q1 baseline.

---

## 6. Visualizations

All charts generated with Plotly (interactive HTML + static PNG where possible):

| Chart | File | Description |
|-------|------|-------------|
| 1 | `chart1_nominal_vs_real_total.html` | Nominal vs Real wages + purchasing power gap (Total) |
| 2 | `chart2_gap_vs_yoy.html` | Purchasing power gap & Real wage YoY growth (Total) |
| 3 | `chart3_cumulative_by_activity.html` | Cumulative real wage change by 21 economic activities |
| 4 | `chart4_heatmap_yoy.html` | Heatmap: Real wage YoY growth by sector × quarter |
| 5 | `chart5_gender_comparison.html` | Real wage & cumulative change by gender (Total activity) |
| 6 | `chart6_sectoral_recovery.html` | Bar: Trough depth vs recovery by sector |

### Dashboard (2×2 Grid)
- `egypt_wages_dashboard.html` — CDN version for GitHub Pages
- `egypt_wages_dashboard.png` — Static image for README

---

## 7. Interpretation & Implications

### 8.1 Crisis Timeline
1. **2020–2021**: Mild inflation, real wages stable/slight growth
2. **2022**: Ukraine war impact, inflation accelerates, real wages begin declining
3. **2023**: Currency devaluation (Mar 2023), peak inflation (38% YoY Sep 2023), severe real wage erosion
4. **2024**: Tight monetary policy, inflation moderating but real wages still negative YoY through Q3

### 8.2 Policy Implications
- **Sectoral targeting**: Financial, Construction, ICT need wage protection mechanisms
- **Gender equity**: Female-dominated sectors (Education, Health) require targeted support
- **Indexation**: Mining resilience suggests commodity-linked wages provide buffer

---

## 8. Limitations & Caveats

| Limitation | Impact | Mitigation |
|------------|--------|------------|
| ILOSTAT LFS ≈22-24% below CAPMAS enterprise | Absolute levels conservative | Report % changes (relative), note discrepancy |
| Household survey (self-reported) | Recall bias, informal inclusion | Compare with enterprise survey; note methodology |
| LFS sample composition varies | Quarter-to-quarter noise | Use 4-quarter moving averages for trends |
| CPI reconstructed from YoY/12 | **Approximation** — assumes uniform monthly inflation; larger error during high inflation (2022, 2024) | Use official CAPMAS monthly index for production |
| 2020 Q1 single base | No chain-linking | Robust for 5-year window; extendable |
| Small N in Mining, Real Estate, X | Unreliable sector estimates | Flag in visualizations; interpret cautiously |
| Sectoral vs aggregate discrepancy | Composition effects | Weighted averages; workforce shifts across sectors |

---

## 9. Reproducibility

All code in `notebooks/01_analysis.ipynb` — 9 executable steps:
1. Load data (local Excel files from `data/interim/`)
2. Clean & validate
3. Reconstruct CPI index from CBE YoY
4. Merge wages + CPI on quarter
5. Compute real wages & derived metrics
6. Exploratory analysis & quality checks
7. Generate 6 individual charts
8. Build 2×2 dashboard
9. Export CSV, HTML, PNG, SQL

**Dependencies**: `requirements.txt` (pandas, numpy, plotly, openpyxl, kaleido, jupyterlab)

---

## 10. Future Work

- [ ] Replace ILOSTAT LFS wages with official CAPMAS enterprise quarterly bulletins
- [ ] Use official CAPMAS monthly CPI index (not reconstructed from YoY)
- [ ] Extend to 2025 Q1–Q2 when data published
- [ ] Add regional breakdown (governorate-level)
- [ ] Incorporate core inflation (CBE) vs headline (CAPMAS) comparison
- [ ] Build chain-linked real wage index for longer horizons
- [ ] Add wage share of GDP analysis from national accounts

---

## Appendix: Data Dictionary

| Column | Type | Description |
|--------|------|-------------|
| year | int | Calendar year (2020–2024) |
| quarter | int | Quarter (1–4) |
| economic_activity | str | ISIC-Rev.4 section (21 activities + Total) |
| gender | str | Male / Female / Total |
| avg_monthly_wage_egp | float | Nominal average monthly wage (EGP) |
| cpi_rebased | float | CPI index, 2020 Q1 average = 100 |
| real_wage_egp | float | Real wage = nominal / (cpi_rebased/100) |
| cumulative_pct | float | Cumulative % change vs 2020 Q1 |
| real_wage_yoy | float | Year-over-year real wage growth % |
| nominal_wage_yoy | float | Year-over-year nominal wage growth % |
| purchasing_power_gap | float | (CPI-100)/CPI × 100 = erosion % |

---

*End of Report*
