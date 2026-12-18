library(tidyverse)
library(ggplot2)

clean <- read_csv("data-raw/clean_results.csv")

# Data after 2000 with normal size grid
modern <- clean |> filter(year >= 2000, grid <= 20)

dir.create("figures", showWarnings = FALSE)

# Calculate the Spearman rank correlation between grid and positionOrder
cor(modern$grid, modern$positionOrder, method = "spearman") # 0.574567

scatter_plot <- ggplot(modern, aes(grid, positionOrder)) +
  geom_jitter(alpha = 0.1, width = 0.3, height = 0.3) +
  geom_smooth(method = "lm", se = FALSE, colour = "red") +
  labs(title = "Grid position vs. finishing position (2000 onward)", x = "Grid position", y = "Finishing position")

ggsave("figures/01_scatter.png", plot = scatter_plot, width = 7, height = 5)

# Win and podium rate by grid slot
by_slot <- modern |>
  group_by(grid) |>
  summarise(
    n = n(),
    win_rate = mean(positionOrder == 1),
    podium_rate = mean(positionOrder <= 3)
  )

win_rate_plot <- ggplot(by_slot, aes(factor(grid), win_rate)) +
  geom_col() +
  scale_y_continuous(labels = scales::percent) +
  labs(title = "Win probability by starting position", x = "Grid position", y = "Win rate")

ggsave("figures/02_win_rate.png", plot = win_rate_plot, width = 7, height = 5)

podium_rate_plot <- ggplot(by_slot, aes(factor(grid), podium_rate)) +
  geom_col() +
  scale_y_continuous(labels = scales::percent) +
  labs(title = "Podium probability by starting position", x = "Grid position", y = "Podium rate")

ggsave("figures/03_podium_rate.png", plot = podium_rate_plot, width = 7, height = 5)

# Places gained
gain <- modern |>
  filter(finished) |>
  group_by(grid) |>
  summarise(avg_gain = mean(places_gained))

gain_plot <- ggplot(gain, aes(grid, avg_gain)) +
  geom_col() +
  labs(title = "Average places gained by starting slot (finishers only)", x = "Grid position", y = "Places gained")

ggsave("figures/04_places_gained.png", plot = gain_plot, width = 7, height = 5)

# Has the grid's influence changed over time?
by_year <- clean |>
  filter(year >= 1990, grid <= 20) |>
  group_by(year) |>
  summarise(rho = cor(grid, positionOrder, method = "spearman"))

year_plot <- ggplot(by_year, aes(year, rho)) +
  geom_line() +
  geom_point() +
  labs(title = "How strongly has grid influenced the results over time?", x = "Season",
       y = "Spearman correlation")

ggsave("figures/05_cor_by_year.png", plot = year_plot, width = 7, height = 5)
