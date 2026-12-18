library(tidyverse)

na_codes <- c("", "NA", "\\N")

results <- read_csv("data-raw/results.csv", na = na_codes)
races <- read_csv("data-raw/races.csv", na = na_codes)
circuits <- read_csv("data-raw/circuits.csv", na = na_codes)
status <- read_csv("data-raw/status.csv", na = na_codes)

# Join the four tables
race_data <- results |>
  left_join(
    races |> select(raceId, year, round, circuitId, race_name = name),
    by = "raceId"
  ) |>
  left_join(
    circuits |> select(circuitId, circuit_name = name, country),
    by = "circuitId"
  ) |>
  left_join(status, by = "statusId") |>
  mutate(
    finished = !is.na(position),
    places_gained = grid - positionOrder
  )

# Sanity checks
nrow(results) == nrow(race_data) # TRUE
race_data |> count(grid == 0) # no of pit lane starts (FALSE - 25121, TRUE - 1638)

# Remove rows with pit lane starts
clean <- race_data |>
  filter(grid > 0) |>
  select(raceId, year, round, race_name, circuit_name, country, driverId,
         constructorId, grid, positionOrder, position, finished, status,
         places_gained, points)

write_csv(clean, "data-raw/clean_results.csv")
