library(testthat)

test_that("perfect agreement gives 1", {
  df <- data.frame(grid = 1:5, positionOrder = 1:5)
  expect_equal(grid_correlation(df), 1)
})

test_that("reversed order gives -1", {
  df <- data.frame(grid = 1:5, positionOrder = 5:1)
  expect_equal(grid_correlation(df), -1)
})

test_that("returns a single number between -1 and 1", {
  df <- data.frame(grid = 1:6, positionOrder = c(2, 1, 4, 3, 6, 5))
  result <- grid_correlation(df)
  expect_length(result, 1)
  expect_gte(result, -1)
  expect_lte(result, 1)
})

test_that("method argument is used", {
  df <- data.frame(grid = 1:6, positionOrder = c(2, 1, 4, 3, 6, 5))
  expect_equal(grid_correlation(df, method = "pearson"), cor(df$grid, df$positionOrder, method = "pearson"))
})

test_that("missing columns raise an error", {
  expect_error(grid_correlation(data.frame(x = 1:3)))
})
