# Tableau project: South African inflation dashboard and forecast

## The question
How has inflation in South Africa moved since 2012, and where could it go in 2026 and 2027 under different assumptions?

## The data
Monthly CPI data for South Africa from the IMF, January 2012 to April 2026 (172 months), with the index set to December 2024 = 100. The forecast covers May 2026 to December 2027.

## What the dashboard shows
- The CPI index level over time, against the base of 100.
- Year-on-year inflation each month, with the Reserve Bank's 3% and 6% target band drawn as reference lines.
- Average inflation for each year, coloured from low (green) to high (red).
- A forecast of inflation under three scenarios (best, base and worst case), also compared with the target band.
- The forecast CPI index level under each scenario.
- A box with the dataset details: country, index, frequency, reference period, model and number of observations.

## How the forecast was made
I used an exponential smoothing (ETS) model for the base case and set a lower and a higher monthly growth rate for the best and worst cases. The scenarios show a range of possibilities under stated assumptions. They are not predictions.

## What it shows
- The yearly averages range from 3.2% (2025) to 7.0% (2022).
- Inflation was above the 6% ceiling in 2013 and 2014, in 2016 and 2017, and in 2022 and 2023.
- In the forecast, the worst case goes above the 6% ceiling, the base case stays inside the band, and the best case moves toward the 3% floor.

## Things to keep in mind
- 2012 has no year-on-year figure, because there is no earlier year to compare with, so the inflation charts start in 2013.
- The forecast depends on the assumptions I chose, and a model based on past inflation cannot predict shocks.

## Skills shown (basic level)
Building a dashboard in Tableau with several linked views, line, bar and colour-scale charts, reference lines for a target band, and comparing scenarios.

## Dashboard
![South Africa CPI dashboard](tableau_dashboard.png)

A live version is available on request.
