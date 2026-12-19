library(testthat)

df <- data.frame(grid = c(1, 1, 2, 2), positionOrder = c(1, 5, 2, 1))

test_that("win and podium rates are computed correctly", {
  res <- win_rate_by_grid(df)
  expect_equal(res$win_rate[res$grid == 1], 0.5)
  expect_equal(res$podium_rate[res$grid == 1], 0.5)
  expect_equal(res$podium_rate[res$grid == 2], 1)
  expect_equal(res$n, c(2, 2))
})

test_that("output had the expected columns", {
  res <- win_rate_by_grid(df)
  expect_named(res, c("grid", "n", "win_rate", "podium_rate"))
})

test_that("max_grid limits the number of slots", {
  big <- data.frame(grid = 1:5, positionOrder = 1:5)
  expect_equal(nrow(win_rate_by_grid(big, max_grid = 3)), 3)
})

test_that("rates stay between 0 an 1", {
  res <- win_rate_by_grid(df)
  expect_true(all(res$win_rate >= 0 & res$win_rate <= 1))
  expect_true(all(res$podium_rate >= 0 & res$podium_rate <= 1))
})

test_that("missing columns raise an error", {
  expect_error(win_rate_by_grid(data.frame(x = 1:3)))
})
