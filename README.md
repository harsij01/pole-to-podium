
# poletopodium

**Does starting position decide an F1 race?**

`poletopodium` is an R package for cleaning Formula 1 race results and measuring how strongly a driver's starting 
grid position predicts where they finish. It was built as my final project for CS50's Introduction to programming
with R.

## Installation

``` r
# install.packages("devtools")
devtools::install_github("harsij01/pole-to-podium")
```

## Data

The package works with the Kaggle dataset
[Formula 1 World Championship (1950 - 2020)](https://www.kaggle.com/datasets/rohanrao/formula-1-world-championship-1950-2020).
Download it and place the CSV files in a folder such as `data-raw/`. The package needs `results.csv`, `races.csv`,
`circuits.csv` and `status.csv`. The data are not included in this repository.

## Quick start

```r
library(poletopodium)
library(readr)

na_codes <- c("", "NA", "\\N")
results <- read_csv("data-raw/results.csv", na = na_codes)
races <- read_csv("data-raw/races.csv", na = na_codes)
circuits <- read_csv("data-raw/circuits.csv", na = na_codes)
status <- read_csv("data-raw/status.csv", na = na_codes)

#Join the tables, drop pit-lane starts, keep 2000 onward
clean <- clean_f1_results(results, races, circuits, status, min_year = 2000)

grid_correlation(clean) # Spearman correlation of grid vs. finish
win_rate_by_grid(clean) # win and podium rate for each starting slot
plot_grid_vs_finish(clean) # scatter plot with trend line
```

## Functions

| Function | What it does |
|---|---|
| `clean_f1_results` | Joins results, races, circuits and status tables; adds `finished` and `places_gained`; optionally drops pit-lane starts and early seasons |
| `grid_correlation` | Returns the correlation between grid and finishing position (Spearman by default) |
| `win_rate_by_grid` | Returns win rate and podium rate fro each starting slot |
| `plot_grid_vs_finish` | Draws grid position against finishing position with a linear trend |

Each function has a help page, for example `?grid_correlation`

## Findings

Using races from 2000 onward with grids of up to 20 cars:

- **Overall relationship:** the Spearman correlation between grid position and finishing position is **0.5862499**: 
starting position matters a lot, but it does not decide the race on its own.
- **Pole position:** drivers starting from pole won **50.7%** of the races and finished on the podium **78.3%** of
the time.
- **Falling off quickly:** win rates drop sharply with each slot further back, and from outside the top 10 wins are
rare but not impossible.
- ADD A LINE ABOUT THE TREND OVER TIME IF YOU ANALYSED IT.

## Design choices

- Drivers who started from the pit lane (`grid == 0`) are dropped by default, because `0` is not a real grid 
position.
- The main analysis uses races from 2000 onward, when grid sizes and reliability were more comparable.
- `positionOrder` is used as the finishing position because it is defined for every driver, including retirements.

## Testing 

```r
devtools::test()
```

The tests use small hand-made data frames, so they run without the Kaggle data.

## License

MIT. See `LICENSE.md`.

## Data credit

Race data from the Kaggle dataset by Rohan Rao (CC0), originally compiled from the Ergast API. This project is 
unofficial and is not associated with Formula 1 companies.
