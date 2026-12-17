library(tidyverse)

clean <- read_csv("data/clean_results.csv")

# Data after 2000 with normal size grid
modern <- clean |> filter(year >= 2000, grid <= 20)
