#' Scatter plot of grid position against finishing position
#'
#' @param data A data frame with columns `grid` and `positionOrder`.
#' @param max_grid Highest grid slot to include. Defaults to 20.
#'
#' @return A ggplot object.
#' @export

plot_grid_vs_finish <- function(data, max_grid = 20) {
  required  <- c("grid", "positionOrder")

  if (!all(required %in% names(data))) {
    stop("`data` must contain columns: ", paste(required, collapse = ", "), call. = FALSE)
  }

  data <- dplyr::filter(data, .data$grid <= max_grid)

  ggplot2::ggplot(data, ggplot2::aes(x = .data$grid, y = .data$positionOrder)) +
    ggplot2::geom_jitter(alpha = 0.1, width = 0.3, height = 0.3) +
    ggplot2::geom_smooth(method = "lm", formula = y - x, se = FALSE, colour = "red") +
    ggplot2::labs(title = "Grid position vs. finishing position", x = "Grid position", y = "Finishing position")
}
