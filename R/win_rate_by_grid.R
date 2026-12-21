#' Win and podium rate by starting position
#'
#' @param data A data frame with coumns `grid` and `positionOrder`.
#' @param max_grid Highest grid slot to include. Defaults to 10.
#'
#' @return A data frame with one row per grid slot and coulmns `grid`, `n`, `win_rate` and `podium_rate`.
#' @export
#'
#' @examples
#' df <- data.frame(grid = c(1, 1, 2, 2), positionOrder = c(1, 3, 2, 1))
#' win_rate_by_grid(df)

win_rate_by_grid <- function(data, max_grid = 10) {
  required <- c("grid", "positionOrder")

  if (!all(required %in% names(data))) {
    stop("`data` must contain columns: ", paste(required, collapse = ", "), call. = FALSE)
  }

  data |>
    dplyr::filter(.data$grid <= max_grid) |>
    dplyr::group_by(.data$grid) |>
    dplyr::summarise(
      n = dplyr::n(),
      win_rate = mean(.data$positionOrder == 1),
      podium_rate = mean(.data$positionOrder <= 3)
    )
}
