test_that("returns a gglot object", {
  df <- data.frame(grid = 1:10, positionOrder = 10:1)
  expect_s3_class(plot_grid_vs_finish(df), "ggplot")
})

test_that("max_grid filters the plotted data", {
  df <- data.frame(grid = 1:10, positionOrder = 10:1)
  p <- plot_grid_vs_finish(df, max_grid = 5)
  expect_equal(nrow(p$data), 5)
})

test_that("missing columns raise an error", {
  expect_error(plot_grid_vs_finish(data.frame(1:3)))
})
