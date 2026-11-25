# Python project: South African inflation (CPI)

## The question
How has inflation in South Africa moved since 2012, and when did it go outside the Reserve Bank's 3% to 6% target band?

## The data
The same cleaned monthly CPI data I used in my SQL project (`data/SA_CPI_sql_ready.csv`, January 2012 to April 2026, 172 months). Using the same data meant I could check my Python results against my SQL results.

## What I did
- Loaded the CSV into pandas in Google Colab.
- Checked the size (172 rows, 11 columns), the column types and the missing values. 12 months have no year-on-year figure and 1 has no month-on-month figure, because both need an earlier period to compare with.
- Converted the date column from text to real dates.
- Calculated average inflation for each year with `groupby` and compared it with my SQL results. They matched.
- Drew a line chart of year-on-year inflation with the 3% and 6% target band marked.

## What I found
- 2022 had the highest average inflation (7.03%) and 2025 the lowest (3.20%).
- The lowest month was May 2020 (1.94%) and the highest was July 2022 (8.07%).
- The chart shows inflation breaking above the 6% ceiling in 2013 and 2014, in 2016 and 2017, and in 2022 and 2023. This matches the 43 months above 6% that I counted in SQL.
- By April 2026, the latest month in the data, inflation was 4.02%.

## Things to keep in mind
- 2012 has no year-on-year figure, so the chart starts in 2013.
- 2026 only covers January to April, so its average is not a full-year figure.

## Skills shown (basic level)
Python in Google Colab, pandas (`read_csv`, `head`, `info`, `shape`, `isna`, `to_datetime`, `groupby`, `mean`), a matplotlib line chart, and checking my results two ways.

## Files
- `cpi_python_analysis.ipynb`: the notebook, with my notes between the code
- `python_chart.png`: the chart

## Chart
![South Africa inflation chart](python_chart.png)
