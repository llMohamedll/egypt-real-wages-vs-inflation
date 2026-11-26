-- Gender gap: male vs female real wages, total activity, by quarter.
-- gap_pct is the male premium over female at that quarter.
--
-- Run with:  python sql/run_all.py

WITH m AS (
    SELECT year, quarter, quarter_str, real_wage_egp, cumulative_pct
    FROM   wages
    WHERE  economic_activity = 'Total' AND gender = 'Male'
),
f AS (
    SELECT year, quarter, real_wage_egp, cumulative_pct
    FROM   wages
    WHERE  economic_activity = 'Total' AND gender = 'Female'
)
SELECT m.quarter_str,
       ROUND(m.real_wage_egp, 0)                          AS male_real_egp,
       ROUND(f.real_wage_egp, 0)                          AS female_real_egp,
       ROUND((m.real_wage_egp / f.real_wage_egp - 1) * 100, 1) AS gap_pct,
       ROUND(m.cumulative_pct, 1)                         AS male_cum_pct,
       ROUND(f.cumulative_pct, 1)                         AS female_cum_pct
FROM   m
JOIN   f ON f.year = m.year AND f.quarter = m.quarter
ORDER  BY m.year, m.quarter;
