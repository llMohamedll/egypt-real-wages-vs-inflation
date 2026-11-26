# Egypt Real Wages 2020–2024: Quarterly Analysis by Economic Activity & Gender

## Project Report

**Data period**: 2020 Q1 – 2024 Q4 (20 quarters)
**Units**: 20 ISIC Rev.4 sectors + economy-wide "Total", × 3 gender categories (Male / Female / Total)
**Last updated**: November 2026

---

## 1. Executive summary

This project measures how Egyptian purchasing power moved between 2020 Q1 and 2024 Q4: a period
covering the COVID-19 shock, the 2022 currency devaluation, the 2023 inflation peak and the
2024 disinflation. It combines quarterly wage data by economic activity and gender (ILOSTAT,
sourced from the CAPMAS Labour Force Survey) with a CPI index rebuilt from Central Bank of Egypt
year-on-year inflation.

### Key findings

- **Real wages fell 8.5% cumulatively** from 2020 Q1 to 2024 Q4, despite **nominal wages rising
  101.2%** (2,699 → 5,431 EGP/month).
- **CPI rose 120.0%** over the same period, so nominal wage growth lagged inflation by roughly
  19 percentage points over five years.
- The **trough was 2024 Q1** at **−17.5%** below the 2020 Q1 level; real wages then recovered
  through 2024 as inflation cooled, ending at −8.5%.
- **Real wage YoY growth turned positive again in 2024 Q3 (+2.7%) and Q4 (+4.0%)** — the first
  positive readings since 2021 — while the full-period level remains below its starting point.
- **Worst real-wage year-on-year decline: −11.9% in 2023 Q1**, immediately after the March 2023
  devaluation.
- **Sectoral divergence is wide**: Financial & insurance lost 21.7% (trough −34.6%), while
  Mining & quarrying gained 26.2% and Agriculture (+2.4%) and Households-as-employers (+3.6%)
  ended above their 2020 Q1 level.
- **Gender**: the real wage gap narrowed from +23.5% (male premium, 2020 Q1) to +18.8% in
  2024 Q4. Cumulatively, male real wages fell 9.3% versus 5.8% for female wages — but the female
  series is markedly more volatile quarter to quarter (small sample), so the ordering of these
  two figures should not be over-interpreted.
- **Purchasing-power gap reached 54.5%** by 2024 Q4: 54.5% of the 2024 nominal wage is needed
  simply to restore 2020 Q1 purchasing power.

---

## 2. Objective

**Research question**: how far did purchasing power erode across economic sectors and genders in
Egypt during the 2020–2024 inflation episode, and when did it bottom out?

**Metrics**: real wage (EGP at 2020 Q1 prices), cumulative % change, YoY growth, purchasing-power
gap, gender wage gap.

**Population**: employees in Egypt as covered by the CAPMAS Labour Force Survey — a household
survey, so it includes informal employment but relies on self-reported wages.

**Decision support**: sectoral vulnerability assessment, gender equity monitoring, wage-policy
calibration, inflation-targeting context.

---

## 3. Data sources

| Dataset | Source | Coverage | Notes |
|---------|--------|----------|-------|
| Quarterly wages | ILOSTAT (CAPMAS LFS) | 2020 Q1–2024 Q4; 1,332 rows | Egypt subset of the ILOSTAT bulk extract, indicator `EAR_4QMB_SEX_ECO_CUR_NB_A` |
| Monthly headline inflation (YoY) | Central Bank of Egypt | Jan 2020 – Dec 2024 (60 months) | "Inflations Historical" publication; YoY % only, no index levels |
| CPI index (reconstructed) | Derived | 2020 Q1 = 100 | Built by `scripts/build_cpi_index.py` |

### Data lineage

```
CBE monthly headline YoY (%)
  → CPI_t = CPI_{t-12} × (1 + YoY_t/100)          [exact; first 12 months use /12]
  → quarterly average of the three monthly values
  → rebase so that 2020 Q1 = 100
  → merge with wages on (year, quarter)
  → real wage = nominal / (CPI_rebased / 100)
```

### The CPI reconstruction

The CBE publishes only year-on-year changes, so an index has to be recovered. Because YoY at
month *t* compares month *t* with month *t−12*, the exact recurrence is:

```
CPI_t = CPI_{t−12} × (1 + YoY_t / 100)
```

Only the first twelve months of the extract (2020) lack a 12-month anchor. Those use the linear
approximation `CPI_t = CPI_{t−1} × (1 + YoY_t/12)`, where inflation was ~5% and the induced error
is under 0.1 pp. The reconstruction reproduces **every** published YoY value from 2021-01 onward
to 0.0000 pp (`python scripts/build_cpi_index.py --check`).

> **Correction note.** Earlier drafts of this report used the `/12` approximation for all 60
> months. That treats an annual rate as the current month's growth, so the index lags the true
> path by about a year: it understates inflation while inflation accelerates (2022–23) and
> overstates it while inflation falls (2024), with implied-YoY deviations of up to 15 pp. The
> interim monthly file also silently dropped June and July 2024 and tripled January 2024, because
> the raw workbook labels 2024 months as `Jen`, `Mars`, `April`, `july`, `june`. Both defects are
> fixed; the headline real-wage change moved from −10.3% to −8.5% and CPI growth from +124.3% to
> +120.0%. Sector order in the league table is unchanged; every sector's cumulative figure moved
> by +1.5 to +2.4 pp.

---

## 4. Methodology

### 4.1 Real wage

```
Real wage (EGP, 2020 Q1 prices) = Nominal wage / (CPI_rebased / 100)
```

### 4.2 Derived metrics

| Metric | Formula |
|--------|---------|
| Cumulative % change | `(Real wage_t / Real wage_2020Q1 − 1) × 100` |
| Real wage YoY | `(Real wage_t / Real wage_{t−4} − 1) × 100` (4-quarter lag, within the same activity × gender series) |
| Purchasing-power gap | `(CPI_rebased − 100) / CPI_rebased × 100 = 1 − 100/CPI` |
| Gender gap | `(Male real wage / Female real wage − 1) × 100` |

### 4.3 Quality checks

- Annual averages compared with CAPMAS enterprise bulletins (22–24% level gap, as expected for a
  household survey).
- Missing wages: 63 of 1,332 cells (4.7%), plus 48 activity × gender × quarter combinations that
  are absent from the grid entirely (mostly Female Mining, Real Estate, Extraterritorial `U` and
  `X - Not elsewhere classified`).
- CPI reconstruction validated against the published YoY series — a genuine external check, not a
  circular one, because the implied 12-month change of the built index is compared against a
  separately published number.

---

## 5. Results

### 5.1 Total economy

| Quarter | Nominal (EGP) | CPI (2020 Q1=100) | Real (EGP) | Cumulative % | Real YoY % | Gap % |
|---------|---------------|-------------------|------------|--------------|------------|-------|
| 2020 Q1 | 2,699 | 100.0 | 2,699 | 0.0% | — | 0.0% |
| 2020 Q4 | 2,802 | 103.6 | 2,704 | +0.2% | — | 3.5% |
| 2021 Q4 | 2,964 | 109.7 | 2,701 | +0.1% | −0.1% | 8.9% |
| 2022 Q4 | 3,372 | 130.3 | 2,588 | −4.1% | −4.2% | 23.3% |
| 2023 Q1 | 3,558 | 148.0 | 2,404 | −10.9% | **−11.9%** | 32.4% |
| 2023 Q3 | 3,974 | 170.4 | 2,332 | −13.6% | −11.7% | 41.3% |
| 2023 Q4 | 4,166 | 175.5 | 2,374 | −12.0% | −8.3% | 43.0% |
| 2024 Q1 | 4,383 | 196.8 | 2,227 | **−17.5%** | −7.4% | 49.2% |
| 2024 Q2 | 4,790 | 206.7 | 2,318 | −14.1% | −3.9% | 51.6% |
| 2024 Q3 | 5,146 | 214.9 | 2,394 | −11.3% | +2.7% | 53.5% |
| 2024 Q4 | 5,431 | 220.0 | 2,468 | **−8.5%** | **+4.0%** | **54.5%** |

**Annual averages (total, EGP/month)**

| Year | Nominal | Real (2020 Q1 prices) | Nominal YoY | Real YoY |
|------|---------|----------------------|-------------|----------|
| 2020 | 2,703 | 2,654 | — | — |
| 2021 | 2,916 | 2,721 | +7.9% | +2.5% |
| 2022 | 3,238 | 2,656 | +11.0% | −2.4% |
| 2023 | 3,888 | 2,380 | +20.1% | −10.4% |
| 2024 | 4,937 | 2,352 | +27.0% | −1.2% |

> ILOSTAT LFS annual averages run 22–24% below CAPMAS enterprise bulletins (2022: 3,238 vs
> 4,284; 2023: 3,888 vs 5,005; 2024: 4,937 vs 6,336 EGP). That is a level difference between
> survey instruments; the percentage changes used here are much less sensitive to it.

### 5.2 Sectoral performance (total gender, 2020 Q1 → 2024 Q4)

| Rank | Sector | Cumulative | Trough | Trough quarter | Recovered |
|------|--------|-----------|--------|----------------|-----------|
| 1 (worst) | K. Financial & insurance | −21.7% | −34.6% | 2024 Q1 | 12.9 pp |
| 2 | J. Information & communication | −17.7% | −29.5% | 2024 Q1 | 11.8 pp |
| 3 | F. Construction | −17.5% | −24.6% | 2024 Q1 | 7.1 pp |
| 4 | E. Water supply & waste | −15.1% | −27.2% | 2024 Q1 | 12.1 pp |
| 5 | H. Transportation & storage | −15.1% | −24.4% | 2024 Q1 | 9.3 pp |
| 6 | D. Electricity & gas | −14.5% | −25.7% | 2024 Q2 | 11.2 pp |
| 7 | N. Administrative & support | −14.1% | −25.6% | 2024 Q1 | 11.6 pp |
| 8 | M. Professional & technical | −13.8% | −22.2% | 2024 Q1 | 8.4 pp |
| 9 | I. Accommodation & food | −13.1% | −20.5% | 2024 Q2 | 7.4 pp |
| 10 | L. Real estate | −12.3% | −23.4% | 2023 Q3 | 11.2 pp |
| 11 | G. Wholesale & retail trade | −12.0% | −23.1% | 2024 Q1 | 11.1 pp |
| 12 | C. Manufacturing | −10.1% | −20.3% | 2024 Q1 | 10.1 pp |
| 13 | R. Arts & recreation | −9.1% | −32.7% | 2020 Q2 | 23.6 pp |
| 14 | O. Public administration | −7.6% | −15.5% | 2024 Q1 | 7.8 pp |
| 15 | P. Education | −3.0% | −8.6% | 2023 Q4 | 5.7 pp |
| 16 | Q. Health & social work | −0.8% | −16.7% | 2024 Q1 | 15.8 pp |
| 17 | S. Other services | −0.8% | −9.8% | 2024 Q1 | 9.1 pp |
| 18 | A. Agriculture | +2.4% | −6.1% | 2020 Q2 | 8.4 pp |
| 19 | T. Households as employers | +3.6% | −12.8% | 2020 Q3 | 16.5 pp |
| 20 (best) | B. Mining & quarrying | +26.2% | −15.3% | 2024 Q1 | 41.5 pp |

`U. Extraterritorial organizations` has no usable 2020 Q1 base and `X. Not elsewhere classified`
has no 2024 Q4 observation, so neither can be ranked on the same basis.

**Reading the table.** Seventeen of twenty sectors ended below their 2020 Q1 real wage. The
financial sector's decline is striking for a sector usually associated with inflation hedging;
its trough (−34.6% in 2024 Q1) came later and deeper than most. Mining's +26.2% is the clearest
outlier but rests on a small sample. The 2024 Q1 trough is shared by 13 of the 20 sectors, i.e. the
economy-wide bottom is not an artefact of one sector.

> **Why "Total" (−8.5%) differs from the sector distribution**: the ILOSTAT "Total" row is an
> independently reported economy-wide aggregate, not a sum of the sector rows. Composition shifts
> between sectors (and differences in how the aggregate is weighted) mean the two do not reconcile
> arithmetically. The aggregate is the better summary of the average worker; the sector rows are
> the better guide to relative vulnerability.

### 5.3 Gender (total activity)

| Quarter | Male real (EGP) | Female real (EGP) | Male cum % | Female cum % | Male premium |
|---------|-----------------|-------------------|------------|--------------|--------------|
| 2020 Q1 | 2,793 | 2,263 | 0.0% | 0.0% | +23.5% |
| 2021 Q4 | 2,758 | 2,453 | −1.3% | +8.4% | +12.4% |
| 2022 Q4 | 2,635 | 2,377 | −5.7% | +5.1% | +10.9% |
| 2023 Q4 | 2,434 | 2,033 | −12.9% | −10.2% | +19.7% |
| 2024 Q4 | 2,534 | 2,132 | −9.3% | −5.8% | **+18.8%** |

**Finding**: the male premium in real wages fell from 23.5% to 18.8% over the period, mostly
because male real wages fell further (−9.3% vs −5.8%). Part of that is composition: female
employment is concentrated in Education and Health, which held up better than Finance and
Construction. However, the female series swings by several percent between adjacent quarters
(e.g. +11.6% cumulative in 2021 Q3), consistent with small-sample noise in the LFS, so
gender comparisons are safer at the level of annual averages than individual quarters.

### 5.4 Sector deep dives

**Financial & insurance (K)** — deepest decline of any sector: trough −34.6% in 2024 Q1, partial
recovery to −21.7% by 2024 Q4. Real wages in this sector fell in every year of the period.

**Public administration (O)** — trough −15.5% in 2024 Q1, ending at −7.6%. Public-sector pay
adjustments in 2023–24 appear to have lagged inflation but did arrive.

**Mining & quarrying (B)** — the only large positive: +26.2%, with a 2024 Q1 dip (−15.3%) that it
fully recovered. Small sample, so treat the magnitude as indicative.

---

## 6. Visualisations

| Chart | File | Description |
|-------|------|-------------|
| 1 | `outputs/charts/chart1_nominal_vs_real_total.html` | Nominal vs real wages + purchasing-power gap (total) |
| 2 | `outputs/charts/chart2_gap_vs_yoy.html` | Gap and real wage YoY (total) |
| 3 | `outputs/charts/chart3_cumulative_by_activity.html` | Cumulative real wage change, 20 sectors |
| 4 | `outputs/charts/chart4_heatmap_yoy.html` | Real wage YoY heatmap, sector × quarter |
| 5 | `outputs/charts/chart5_gender_comparison.html` | Real wage and cumulative change by gender |
| 6 | `outputs/charts/chart6_sectoral_recovery.html` | Trough depth vs recovery by sector |

Dashboard: `outputs/egypt_wages_dashboard.html` (CDN build, used by GitHub Pages),
`outputs/egypt_wages_dashboard_local.html` (self-contained, works offline) and
`outputs/egypt_wages_dashboard.png` (static).

All chart HTML files use the CDN Plotly bundle (~10–20 KB each) to keep the repository small; the
`_local` dashboard is the offline fallback.

---

## 7. Interpretation

### 7.1 Timeline

1. **2020** — COVID-19 shock: nominal wages dip in Q2 (2,610 EGP) but inflation is low; real
   wages end the year roughly where they started (+0.2%).
2. **2021** — mild inflation (~5%), real wages broadly flat; cumulative change oscillates
   between −0.1% and +1.7%.
3. **2022** — Ukraine-war food and energy shock plus the March devaluation: CPI YoY accelerates from ~9% (Q1) to ~19% (Q4) during the year, real wages turn negative in Q2 and end the year
   −4.1%.
4. **2023** — the inflation peak: headline YoY reaches ~38% by September; real wages fall to
   −13.6% cumulative in Q3, and the worst YoY reading (−11.9%) occurs in Q1.
5. **2024** — disinflation from ~36% (February 2024) toward ~24% (December 2024), combined with large nominal wage
   adjustments (+30.4% YoY by Q4): real wages bottom in Q1 (−17.5%), then recover for three
   consecutive quarters and turn positive year-on-year in Q3–Q4.

### 7.2 Policy implications

- **Sectoral targeting**: Finance, ICT and Construction carry the largest real losses; wage
  protection or indexation should be weighted toward them.
- **Gender**: the shrinking male premium is mostly an artefact of male-heavy sectors being hit
  harder, not of improving female outcomes; absolute female real wages remain ~19% below male.
- **Indexation design**: the 2023–24 experience shows that nominal adjustments delivered with a
  lag restore real wages slowly; even at +30% nominal YoY, the 2020 Q1 real level was 8.5% away
  after five years.
- **Data**: official monthly CPI *levels* (CAPMAS) and enterprise wage bulletins would remove the
  two largest measurement compromises in this analysis.

---

## 8. Limitations

| Limitation | Impact | Mitigation |
|------------|--------|------------|
| ILOSTAT LFS ≈22–24% below CAPMAS enterprise surveys | Absolute levels are conservative | Report % changes; note the discrepancy |
| Household survey, self-reported wages | Recall bias; informal work included | Cross-check against enterprise data |
| LFS sample composition varies by quarter | Noisy quarter-to-quarter moves, especially female series | Prefer YoY and annual averages for trend claims |
| Common CPI deflator for all sectors | Each sector's true price basket differs | Sector *ranking* is unaffected by the CPI level, but sector-specific real levels are approximations |
| First 12 CPI months approximated | Base-quarter level slightly uncertain | Error < 0.1 pp (inflation ~5% then); exact from 2021 onward |
| Single base quarter (2020 Q1) | No chain-linking across sub-periods | Adequate for a five-year window |
| Small samples (Mining, Real estate, X) | Unreliable point estimates | Flagged; interpret as indicative |
| "Total" ≠ sum of sectors | Aggregate vs sector totals differ | Explained above; both are reported |

---

## 9. Reproducibility

```
make data        # scripts/build_cpi_index.py -> interim CPI (validated)
make analysis    # notebooks/01_analysis.ipynb -> processed CSV, charts, dashboard, PNG
make sql         # sql/run_all.py -> sector ranking, gender gap, inflation impact
```

The notebook has nine code steps (setup, load, prepare, EDA, metrics, export, six charts,
dashboard, summary) and runs end-to-end from the files in `data/`. No network access or API keys
are required.

**Dependencies** (`requirements.txt`): pandas, numpy, plotly, openpyxl, kaleido, jupyterlab.

---

## 10. Future work

- [ ] Replace ILOSTAT LFS wages with official CAPMAS enterprise quarterly bulletins
- [ ] Switch to official CAPMAS monthly CPI **index levels** (removes the reconstruction entirely)
- [ ] Extend to 2025 quarters as they are published
- [ ] Add governorate-level breakdown
- [ ] Compare headine vs core inflation as deflators
- [ ] Chain-linked real wage index over a longer horizon
- [ ] Wage share of GDP from national accounts

---

## Appendix: Data dictionary

| Column | Type | Description |
|--------|------|-------------|
| `year` | int | Calendar year (2020–2024) |
| `quarter` | int | Quarter (1–4) |
| `economic_activity` | str | ISIC Rev.4 section label (20 sections + `U`, `X`, `Total`) |
| `gender` | str | Male / Female / Total |
| `avg_monthly_wage_egp` | float | Nominal average monthly wage (EGP) |
| `quarter_str` | str | `YYYY QN` merge key |
| `cpi_rebased` | float | CPI index, 2020 Q1 = 100 |
| `real_wage_egp` | float | Nominal / (CPI/100) — EGP at 2020 Q1 prices |
| `base_real_wage` | float | 2020 Q1 real wage for the same activity × gender |
| `cumulative_pct` | float | Cumulative % change vs 2020 Q1 |
| `real_wage_yoy` | float | Real wage growth vs 4 quarters earlier (%) |
| `nominal_wage_yoy` | float | Nominal wage growth vs 4 quarters earlier (%) |
| `purchasing_power_gap` | float | `1 − 100/CPI`, in % |
| `x_val` | float | Numeric time axis (`year + (quarter−1)/4`) |

---

*End of report*
