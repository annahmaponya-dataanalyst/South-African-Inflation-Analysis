# Data analyst portfolio

I'm a junior data analyst. This repository holds four small projects that use the same South African inflation data (CPI) in four different tools. Each folder has its own README with the question, what I did and what I found. My contact details are on my CV.

## The projects

| Project | Tool | What it shows |
|---|---|---|
| [SQL](sql/) | SQLite | Eight queries: grouping, averages, `CASE WHEN`, and a `JOIN` across two tables |
| [Python](python/) | Python (pandas) in Google Colab | Loading and checking data, converting dates, a line chart of inflation against the target band |
| [Excel](excel/) | Excel | Cleaning the raw IMF download with formulas, then a pivot table and a chart |
| [Tableau](tableau/) | Tableau | A dashboard with a three-scenario inflation forecast |

The [data](data/) folder holds the cleaned CSV I used for SQL and Python.

## One question, four ways
All four projects ask the same question: how has South African inflation moved since 2012, and how often was it inside the Reserve Bank's 3% to 6% target band? I got the same answers in each tool. For example, inflation was within the band in 106 months, above it in 43 and below it in 11. Yearly averages match across SQL, Python and Excel to within 0.01.

## Skills (basic level)
- **Excel:** cleaning data with formulas, `IF`, `COUNTIF`, text and date functions, pivot tables, charts
- **SQL:** `SELECT`, `WHERE`, `GROUP BY`, `ORDER BY`, `LIMIT`, aggregate functions, `CASE WHEN`, `JOIN`
- **Python:** pandas basics (`read_csv`, `info`, `groupby`, `to_datetime`) and a matplotlib chart
- **Tableau:** dashboards with several linked views, reference lines and scenario comparison
- **Checking my work:** I compare results across tools and note what is missing or approximate

## What I'm learning next
I'm working on getting more confident with SQL and Python, and I'd like to apply them to agricultural and food data.

## About the data
Monthly CPI for South Africa from the IMF, January 2012 to April 2026. The raw download was messy, so the Excel project shows how I cleaned it. 2012 has no year-on-year figure and 2026 only covers four months. Each project's README explains this.
