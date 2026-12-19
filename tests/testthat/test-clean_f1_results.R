library(testthat)

make_tables <- function() {
  list(
    results = data.frame(
      raceId = 1, driverId = 1:3, constructorId = 1:3, grid = c(1, 2, 0), positionOrder = c(2, 1, 3),
      position = c(2, 1, NA), statusId = c(1, 1, 5), points = c(18, 25, 0)
    ),
    races = data.frame(raceId = 1, year = 2020, round = 1, circuitId = 1, name = "Test GP"),
    circuits = data.frame(circuitId = 1, name = "Test Circuit", country = "UK"),
    status = data.frame(statusId = c(1, 5), status = c("Finished", "Engine"))
  )
}

run_clean <- function(t, ...) {
  clean_f1_results(t$results, t$races, t$circuits, t$status, ...)
}

test_that("pit-lane starters are dropped by default", {
  t <- make_tables()
  expect_equal(nrow(run_clean(t)), 2)
  expect_equal(nrow(run_clean(t, drop_pit_lane = FALSE)), 3)
})

test_that("places gined is grid minus finishing position", {
  out <- run_clean(make_tables())
  expect_equal(out$places_gained, c(-1, 1))
})

test_that("finished flag is FALSE when position is missing", {
  out <- run_clean(make_tables(), drop_pit_lane = FALSE)
  expect_equal(out$finished, c(TRUE, TRUE, FALSE))
})

test_that("joined columns are present", {
  out <- run_clean(make_tables())
  expect_true(all(c("race_name", "circuit_name", "country", "status", "finished", "places_gained") %in% names(out)))
})

test_that("min_year filters out earlier seasons", {
  t <- make_tables()
  expect_equal(nrow(run_clean(t, min_year = 2020)), 2)
  expect_equal(nrow(run_clean(t, min_year = 2021)), 0)
})

test_that("missing columns in results raise an error", {
  t <- make_tables()
  t$results$grid<- NULL
  expect_error(run_clean(t), "missing columns")
})
