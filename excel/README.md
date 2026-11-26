# Excel project: South African inflation (CPI), from raw data to analysis

## The question
How has inflation in South Africa moved since 2012, and how often was it inside the Reserve Bank's 3% to 6% target band?

## The data
Monthly CPI data for South Africa from the IMF (January 2012 to April 2026, 172 months). The workbook keeps the data exactly as I downloaded it on the `Raw` sheet, so you can see what I started with.

## What was messy in the raw data
- It had 23 columns, but only 2 held real data (`TIME_PERIOD` and `OBS_VALUE`). The other 21 repeated the same long text on every row.
- The dates were text like `Jan-12` (and `Sept` for September).
- The numbers were stored as text, with decimal points.
- The file used semicolons between values.

## What I did
1. Copied the two useful columns to a new `Clean` sheet.
2. Turned the index values into numbers with `NUMBERVALUE`.
3. Built `Year`, `Month_Number` and a real `Date` from the text, using `RIGHT`, `SEARCH` and `DATE`.
4. Calculated year-on-year and month-on-month inflation with formulas and `ROUND`.
5. Added the target band (below, within or above) and the economic phase with `IF` formulas.
6. Checked my work with `COUNTIF`.
7. Made a pivot table of average inflation by year, and a line chart from it.
8. Wrote an `About` sheet that explains each step.

## What I found
- Inflation was within the 3% to 6% band in 106 months, above it in 43 and below it in 11. These counts match my SQL results.
- Average inflation by year matches my SQL and Python results to within 0.01 (2021 shows 4.62 here and 4.61 in Python, and 2026 shows 3.41 against 3.40). The difference comes from rounding.
- 2022 had the highest yearly average (7.03%). 2025 had the lowest (3.20%).

## Things to keep in mind
- 2012 has no year-on-year figure, because there is no earlier year to compare with. Those months are left blank.
- 2026 only covers January to April.

## Skills shown (basic level)
Cleaning raw data, text and date formulas (`NUMBERVALUE`, `RIGHT`, `SEARCH`, `DATE`), `ROUND`, `IF`, `COUNTIF`, a pivot table and a chart.

## Files
- `SA_CPI_excel_project.xlsx`: the workbook (sheets: About, Raw, Clean, Pivot)
- `excel_pivot.png`: the pivot table and chart

## Pivot table and chart
![Average inflation by year](excel_pivot.png)
