-- South African CPI analysis (SQL)
-- Data: SA_CPI_sql_ready.csv, imported into a table called cpi (172 monthly rows, Jan 2012 to Apr 2026)
-- Tool: DB Browser for SQLite
-- Note: yoy_inflation_pct and mom_change_pct must be set to REAL (they imported as TEXT at first).


-- SETUP: a small table describing each phase (dates taken from the cpi table)
CREATE TABLE phase_info (
  phase TEXT,
  start_date TEXT,
  end_date TEXT
);

INSERT INTO phase_info VALUES ('Pre-COVID', '2012-01-01', '2019-12-01');
INSERT INTO phase_info VALUES ('COVID-19', '2020-01-01', '2020-12-01');
INSERT INTO phase_info VALUES ('Inflation Surge', '2021-01-01', '2022-12-01');
INSERT INTO phase_info VALUES ('Recovery', '2023-01-01', '2026-04-01');


-- 1. How many months are in the data?
-- Result: 172
SELECT COUNT(*) FROM cpi;


-- 2. What was the average inflation rate in each year?
-- 2012 is skipped because it has no year-on-year figure.
-- Finding: 2022 was highest (7.03%) and 2025 was lowest (3.20%). 2026 only covers Jan to Apr.
SELECT year, ROUND(AVG(yoy_inflation_pct), 2) AS avg_inflation
FROM cpi
WHERE yoy_inflation_pct IS NOT NULL
GROUP BY year
ORDER BY year;


-- 3. How many months fell in each part of the SARB target band?
-- Finding: 106 months within target, 43 above, 11 below (12 months have no data).
SELECT inflation_band, COUNT(*) AS months
FROM cpi
GROUP BY inflation_band
ORDER BY months DESC;


-- 4. Which economic phase had the highest inflation?
-- Finding: the Inflation Surge averaged 5.82%, ahead of Pre-COVID (5.26%) and Recovery (4.44%).
SELECT phase,
       ROUND(AVG(yoy_inflation_pct), 2) AS avg_inflation,
       MAX(yoy_inflation_pct) AS highest,
       MIN(yoy_inflation_pct) AS lowest,
       COUNT(yoy_inflation_pct) AS months
FROM cpi
WHERE yoy_inflation_pct IS NOT NULL
GROUP BY phase
ORDER BY avg_inflation DESC;


-- 5. Which five months had the highest inflation?
-- Finding: all five were in 2022. The peak was 8.07% in July 2022.
SELECT date, yoy_inflation_pct, phase
FROM cpi
ORDER BY yoy_inflation_pct DESC
LIMIT 5;


-- 6. How did prices move from one month to the next?
-- Uses CASE WHEN to turn the month-on-month change into groups.
-- Finding: prices rose by less than 1% in 132 of 171 months.
SELECT
  CASE
    WHEN mom_change_pct < 0 THEN 'Prices fell'
    WHEN mom_change_pct = 0 THEN 'No change'
    WHEN mom_change_pct < 1 THEN 'Rose by less than 1%'
    ELSE 'Rose by 1% or more'
  END AS movement,
  COUNT(*) AS months
FROM cpi
WHERE mom_change_pct IS NOT NULL
GROUP BY movement
ORDER BY months DESC;


-- 7. Phase averages again, this time joining to the phase_info table for the dates.
SELECT p.phase,
       p.start_date,
       p.end_date,
       ROUND(AVG(c.yoy_inflation_pct), 2) AS avg_inflation,
       COUNT(c.yoy_inflation_pct) AS months
FROM cpi AS c
JOIN phase_info AS p ON c.phase = p.phase
WHERE c.yoy_inflation_pct IS NOT NULL
GROUP BY p.phase
ORDER BY p.start_date;


-- 8. In which years did inflation go above the 6% ceiling?
-- Finding: 43 months in total. 2016 had all 12 months above 6%, 2022 had 10.
SELECT year, COUNT(*) AS months_above_6pct
FROM cpi
WHERE yoy_inflation_pct > 6
GROUP BY year
ORDER BY year;
