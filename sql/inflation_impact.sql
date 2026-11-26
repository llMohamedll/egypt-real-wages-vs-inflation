-- Inflation impact: nominal wage vs CPI vs real wage, total economy, by quarter.
-- pp_gap is the purchasing-power gap: the share of the 2024 nominal wage that
-- merely restores 2020 Q1 purchasing power, i.e. 1 - (100 / CPI).
--
-- Run with:  python sql/run_all.py

SELECT quarter_str,
       ROUND(avg_monthly_wage_egp, 0)                        AS nominal_egp,
       ROUND(cpi_rebased, 1)                                 AS cpi_2020q1_100,
       ROUND(real_wage_egp, 0)                               AS real_egp,
       ROUND(cumulative_pct, 1)                              AS real_change_cum_pct,
       ROUND(real_wage_yoy, 1)                               AS real_yoy_pct,
       ROUND(nominal_wage_yoy, 1)                            AS nominal_yoy_pct,
       ROUND(purchasing_power_gap, 1)                        AS gap_pct
FROM   wages
WHERE  economic_activity = 'Total'
  AND  gender = 'Total'
ORDER  BY year, quarter;

-- Headline comparison: first vs last quarter
SELECT 'first' AS point, quarter_str,
       ROUND(avg_monthly_wage_egp, 0) AS nominal_egp,
       ROUND(cpi_rebased, 1)          AS cpi,
       ROUND(real_wage_egp, 0)        AS real_egp
FROM   wages
WHERE  economic_activity = 'Total' AND gender = 'Total'
  AND  year = 2020 AND quarter = 1
UNION ALL
SELECT 'last', quarter_str,
       ROUND(avg_monthly_wage_egp, 0), ROUND(cpi_rebased, 1), ROUND(real_wage_egp, 0)
FROM   wages
WHERE  economic_activity = 'Total' AND gender = 'Total'
  AND  year = 2024 AND quarter = 4;
