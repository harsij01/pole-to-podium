library(tidyverse)

na_codes <- c("", "NA", "\\N")

results <- read_csv("data/results.csv", na = na_codes)
races <- read_csv("data/races.csv", na = na_codes)
circuits <- read_csv("data/circuits.csv", na = na_codes)
status <- read_csv("data/status.csv", na = na_codes)