#' Clean and join raw Formula 1 results tables
#'
#' Joins the race results to race, circuit and status information and adds a `finished` flag and a `places_gained` column
#'
#' @param results Data frame of race results (Kaggle `results.csv`).
#' @param races Data frame of races (`races.csv`).
#' @param circuits Data frame of circuits (`circuits.csv`).
#' @param status Data frame of finishing statuses (`status.csv`).
#' @param min_year Optional number. If given, keep only races from this season onward.
#' @param drop_pit_lane Logical. If `TRUE` (default), drop drivers who started from the pit lane (`grid == 0`).
#'
#' @return A data frame with one row per driver per race.
#' @export
#'
#' @examples
#' results <- data.frame(
#'   raceId = 1, driverId = 1:2, constructorId = 1:2,
#'   grid = c(1, 2), positionOrder = c(2, 1),
#'   position = c(2, 1), statusId = 1, points = c(18, 25)
#' )
#' races <- data.frame(raceId = 1, year = 2020, round = 1,
#'                     circuitId = 1, name = "Test GP"
#' )
#' circuits <- data.frame(circuitId = 1, name = "Test Circuit", country = "UK")
#' status <- data.frame(statusId = 1, status = "Finished")
#' clean_f1_results(results, races, circuits, status)

clean_f1_results <- function(results, races, circuits, status, min_year = NULL, drop_pit_lane = TRUE) {
  needed <- c("raceId", "driverId", "constructorId", "grid", "positionOrder", "position", "statusId", "points")
  missing_cols <- setdiff(needed, names(results))

  if (length(missing_cols) > 0) {
    stop("'results' is missing columns: ", paste(missing_cols, collapse = ", ", call = FALSE))
  }

  race_info <- dplyr::select(races, "raceId", "year", "round", "circuitId", race_name = "name")
  circuit_info <- dplyr::select(circuits, "circuitId", circuit_name = "name", "country")

  out <- results |>
    dplyr::left_join(race_info, by = "raceId") |>
    dplyr::left_join(circuit_info, by = "circuitId") |>
    dplyr::left_join(status, by = "statusId") |>
    dplyr::mutate(
      finished = !is.na(.data$position),
      places_gained = .data$grid - .data$positionOrder
    )

  if(nrow(out) != nrow(results)) {
    warning("Joins changed the number of rows; check for duplicate keys.", call. = FALSE)
  }

  if (drop_pit_lane) out <- dplyr::filter(out, .data$grid > 0)
  if (!is.null(min_year)) out <- dplyr::filter(out, .data$year >= min_year)

  dplyr::select(out, "raceId", "year", "round", "race_name", "circuit_name", "country", "driverId",
                "constructorId", "grid", "positionOrder", "position", "finished", "status", "places_gained",
                "points")
}
