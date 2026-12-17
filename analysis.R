library(tidyverse)

clean <- read_csv("data/clean_results.csv")

# Data after 2000 with normal size grid
modern <- clean |> filter(year >= 2000, grid <= 20)

dir.create("figures", showWarnings = FALSE)

# Calculate the Spearman rank correlation between grid and positionOrder
cor(modern$grid, modern$positionOrder, method = "spearman") # 0.574567

