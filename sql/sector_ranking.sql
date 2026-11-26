-- Sector ranking: cumulative real-wage change from 2020 Q1 to 2024 Q4.
-- Also reports each sector's trough and how much of the loss has been recovered.
--
-- Run with:  python sql/run_all.py            (all queries)
--            sqlite3 -header -column 'data/processed/egypt_real_wages_quarterly_analysis.csv' ...

WITH sector_final AS (
    SELECT economic_activity,
           cumulative_pct AS final_pct,
           real_wage_egp  AS final_real_wage
    FROM   wages
    WHERE  gender = 'Total'
      AND  year = 2024 AND quarter = 4
      AND  economic_activity <> 'Total'
),
sector_trough AS (
    SELECT economic_activity,
           MIN(cumulative_pct) AS worst_pct
    FROM   wages
    WHERE  gender = 'Total'
      AND  economic_activity <> 'Total'
    GROUP  BY economic_activity
),
sector_trough_quarter AS (
    -- first quarter in which each sector hit its own minimum
    SELECT w.economic_activity, w.year, w.quarter
    FROM   wages w
    JOIN   sector_trough t
      ON   t.economic_activity = w.economic_activity
     AND   t.worst_pct = w.cumulative_pct
    WHERE  w.gender = 'Total'
      AND  w.economic_activity <> 'Total'
    GROUP  BY w.economic_activity
)
SELECT RANK() OVER (ORDER BY f.final_pct ASC)                       AS rank_worst_first,
       f.economic_activity,
       ROUND(f.final_pct, 1)                                        AS cumulative_pct,
       ROUND(t.worst_pct, 1)                                        AS trough_pct,
       tq.year || ' Q' || tq.quarter                                 AS trough_quarter,
       ROUND(f.final_pct - t.worst_pct, 1)                           AS recovered_pp,
       CASE WHEN f.final_pct >= 0        THEN 'recovered'
            WHEN f.final_pct - t.worst_pct < 1 THEN 'no recovery'
            ELSE 'partial' END                                      AS status
FROM   sector_final f
JOIN   sector_trough  t  ON t.economic_activity = f.economic_activity
LEFT JOIN sector_trough_quarter tq ON tq.economic_activity = f.economic_activity
WHERE  f.final_pct IS NOT NULL
ORDER  BY f.final_pct ASC;
