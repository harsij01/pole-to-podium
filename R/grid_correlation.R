#' Correlation between grid position and finishing position
#'
#' @param data A data frame with columns `grid` and `positionOrder`.
#' @param method Correlation method: "spearman" (default), "pearson" or "kendall".
#'
#' @return A single number between -1 and 1.
#' @export
#'
#' @examples
#' grid_correlation(data.frame(grid = 1:5, positionOrder = 1:5))

grid_correlation <- function(data, method = "spearman") {
  required <- c("grid", "positionOrder")

  if (!all(required %in% names(data))) {
    stop("`data` must contain columns: ", paste(required, collapse = ", "), call. = FALSE)
  }

  stats::cor(data$grid, data$positionOrder, method = method)
}
