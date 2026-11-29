-- Egypt Real Wages vs Inflation: SQL queries (SQLite dialect)
-- Table: egypt_real_wages_quarterly_analysis (from outputs/egypt_real_wages_quarterly_analysis.csv)

-- name: economy_wide_summary
SELECT
    MIN(year || ' Q' || quarter) AS first_quarter,
    MAX(year || ' Q' || quarter) AS last_quarter,
    COUNT(*) AS n_quarters,
    ROUND(MAX(avg_monthly_wage_egp) / MIN(avg_monthly_wage_egp) * 100 - 100, 1) AS nominal_wage_growth_pct,
    ROUND(MAX(real_wage_egp) / MIN(real_wage_egp) * 100 - 100, 1) AS real_wage_change_pct,
    ROUND(MAX(purchasing_power_gap), 1) AS max_purchasing_power_gap_pct,
    ROUND(MIN(real_wage_yoy), 1) AS peak_real_wage_yoy_decline_pct,
    MAX(CASE WHEN real_wage_yoy > 0 THEN year || ' Q' || quarter END) AS first_positive_yoy_quarter
FROM egypt_real_wages_quarterly_analysis
WHERE economic_activity = 'Total' AND gender = 'Total';

-- name: cpi_growth
SELECT
    ROUND(MAX(cpi_rebased) - 100, 1) AS cpi_growth_pct
FROM egypt_real_wages_quarterly_analysis
WHERE economic_activity = 'Total' AND gender = 'Total';

-- name: sector_cumulative_ranking
SELECT
    economic_activity,
    ROUND(MAX(cumulative_pct), 1) AS cumulative_change_pct
FROM egypt_real_wages_quarterly_analysis
WHERE gender = 'Total'
  AND year = 2024
  AND quarter = 4
  AND economic_activity != 'Total'
  AND economic_activity != 'U. Activities of extraterritorial organizations and bodies'
  AND economic_activity != 'X - Not elsewhere classified'
GROUP BY economic_activity
ORDER BY cumulative_change_pct ASC;

-- name: gender_gap_2024q4
SELECT
    gender,
    ROUND(real_wage_egp, 0) AS real_wage_egp,
    ROUND(cumulative_pct, 1) AS cumulative_change_pct
FROM egypt_real_wages_quarterly_analysis
WHERE economic_activity = 'Total'
  AND year = 2024
  AND quarter = 4
  AND gender IN ('Male', 'Female')
ORDER BY gender;

-- name: real_wage_yoy_timeline
SELECT
    year || ' Q' || quarter AS quarter,
    ROUND(real_wage_yoy, 1) AS real_wage_yoy_pct,
    ROUND(nominal_wage_yoy, 1) AS nominal_wage_yoy_pct,
    ROUND(purchasing_power_gap, 1) AS purchasing_power_gap_pct
FROM egypt_real_wages_quarterly_analysis
WHERE economic_activity = 'Total' AND gender = 'Total'
  AND real_wage_yoy IS NOT NULL
ORDER BY year, quarter;

-- name: sector_heatmap_data
SELECT
    economic_activity,
    year || ' Q' || quarter AS quarter,
    ROUND(real_wage_yoy, 1) AS real_wage_yoy_pct
FROM egypt_real_wages_quarterly_analysis
WHERE gender = 'Total'
  AND real_wage_yoy IS NOT NULL
  AND economic_activity NOT IN ('Total', 'U. Activities of extraterritorial organizations and bodies', 'X - Not elsewhere classified')
ORDER BY economic_activity, year, quarter;

-- name: gender_comparison_timeline
SELECT
    year || ' Q' || quarter AS quarter,
    gender,
    ROUND(real_wage_egp, 0) AS real_wage_egp,
    ROUND(cumulative_pct, 1) AS cumulative_change_pct
FROM egypt_real_wages_quarterly_analysis
WHERE economic_activity = 'Total'
  AND gender IN ('Male', 'Female')
ORDER BY year, quarter, gender;

-- name: sectoral_recovery_2024
SELECT
    economic_activity,
    ROUND(real_wage_yoy, 1) AS real_wage_yoy_2024q4_pct,
    ROUND(cumulative_pct, 1) AS cumulative_change_2024q4_pct
FROM egypt_real_wages_quarterly_analysis
WHERE gender = 'Total'
  AND year = 2024
  AND quarter = 4
  AND economic_activity NOT IN ('Total', 'U. Activities of extraterritorial organizations and bodies', 'X - Not elsewhere classified')
ORDER BY real_wage_yoy_2024q4_pct DESC;

-- name: inflation_impact_by_sector
SELECT
    economic_activity,
    ROUND(AVG(real_wage_yoy), 1) AS avg_real_wage_yoy_pct,
    ROUND(AVG(nominal_wage_yoy), 1) AS avg_nominal_wage_yoy_pct,
    ROUND(MAX(cumulative_pct) - MIN(cumulative_pct), 1) AS total_range_pct
FROM egypt_real_wages_quarterly_analysis
WHERE gender = 'Total'
  AND real_wage_yoy IS NOT NULL
  AND economic_activity NOT IN ('Total', 'U. Activities of extraterritorial organizations and bodies', 'X - Not elsewhere classified')
GROUP BY economic_activity
ORDER BY avg_real_wage_yoy_pct;