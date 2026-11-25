# SQL project: South African inflation (CPI)

## The question
How has inflation in South Africa moved since 2012, and how often did it stay inside the Reserve Bank's 3% to 6% target band?

## The data
Monthly CPI data for South Africa from the IMF, January 2012 to April 2026 (172 months). I cleaned it and saved it as `data/SA_CPI_sql_ready.csv`. The original file used semicolons and decimal commas, so I converted it to commas and decimal points, renamed the columns, and wrote the dates as YYYY-MM-DD so SQL could read them. The original is kept in the same folder.

## What I did
- Imported the CSV into SQLite using DB Browser for SQLite.
- Noticed that one query gave the wrong count. Two columns had imported as text instead of numbers, so I changed them to numbers and re-ran everything.
- Wrote eight queries (all in `cpi_analysis.sql`), each answering one question.
- Made a small `phase_info` table and joined it to the main table.

## What I found
- Inflation was inside the target band in 106 of the 160 months with data (about two thirds). It was above the band in 43 months and below it in 11.
- The highest year was 2022, with average inflation of 7.03%. The peak was 8.07% in July 2022, and the five highest months were all in 2022.
- By phase, the Inflation Surge averaged 5.82%, Pre-COVID 5.26%, Recovery 4.44% and COVID-19 3.24%.
- Inflation went above 6% in 43 months. 2016 had all 12 months above 6%, and 2022 had 10.
- Prices rose by less than 1% in 132 of 171 months, and fell in 14.

## Things to keep in mind
- 2012 has no year-on-year figure, because it needs a previous year to compare with. Those 12 months are left out of the inflation averages.
- 2026 only covers January to April, so its average is not a full-year figure.

## Skills shown
SELECT, WHERE, GROUP BY, ORDER BY, LIMIT, COUNT, AVG, MAX, MIN, ROUND, CASE WHEN, JOIN, importing a CSV, and checking and fixing data types.

## Files
- `cpi_analysis.sql`: all the queries, with the question and finding above each one
- `../data/`: the original and the cleaned CSV

## Example result
![Average inflation by phase](sql_phases.png)
