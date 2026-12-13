describe("quick_summary()", {
  it("returns one row per column with the expected columns", {
    out <- quick_summary(iris)
    expect_true(is.data.frame(out))
    expect_equal(nrow(out), ncol(iris))
    expect_equal(names(out),
                 c("column", "type", "n_missing", "pct_missing", "n_unique",
                   "mean", "median", "sd"))
    expect_equal(out$column, names(iris))
  })

  it("computes numeric statistics correctly", {
    out <- quick_summary(iris)
    expect_equal(out$type[1], "numeric")
    expect_equal(out$mean[1], mean(iris$Sepal.Length))
    expect_equal(out$median[1], median(iris$Sepal.Length))
    expect_equal(out$sd[1], sd(iris$Sepal.Length))
    expect_equal(out$n_unique[1], length(unique(iris$Sepal.Length)))
  })

  it("returns NA statistics for non-numeric columns", {
    out <- quick_summary(iris)
    expect_equal(out$type[5], "factor")
    expect_true(is.na(out$mean[5]))
    expect_true(is.na(out$median[5]))
    expect_true(is.na(out$sd[5]))
    expect_equal(out$n_unique[5], 3L)
  })

  it("counts missing values and percentages", {
    df <- data.frame(x = c(1, NA, 3, NA), y = c("a", "b", "a", NA),
                     stringsAsFactors = FALSE)
    out <- quick_summary(df)
    expect_equal(out$n_missing, c(2L, 1L))
    expect_equal(out$pct_missing, c(50, 25))
    expect_equal(out$n_unique, c(2L, 2L))
    expect_equal(out$mean[1], 2)
    expect_equal(out$type[2], "character")
  })

  it("rounds percentages to 2 decimals", {
    df <- data.frame(x = c(NA, 1, 2))
    expect_equal(quick_summary(df)$pct_missing, 33.33)
  })

  it("handles all-NA columns", {
    df <- data.frame(x = c(NA_real_, NA_real_))
    out <- quick_summary(df)
    expect_equal(out$n_missing, 2L)
    expect_equal(out$pct_missing, 100)
    expect_equal(out$n_unique, 0L)
    expect_true(is.na(out$mean))
    expect_true(is.na(out$sd))
  })

  it("handles zero-row data frames", {
    df <- data.frame(x = numeric(0), y = character(0))
    out <- quick_summary(df)
    expect_equal(nrow(out), 2L)
    expect_equal(out$n_missing, c(0L, 0L))
    expect_equal(out$pct_missing, c(0, 0))
  })

  it("handles zero-column data frames", {
    out <- quick_summary(data.frame())
    expect_true(is.data.frame(out))
    expect_equal(nrow(out), 0L)
    expect_equal(ncol(out), 8L)
  })

  it("errors on non-data-frame input", {
    expect_error(quick_summary(1:3), "data frame")
    expect_error(quick_summary(NULL), "data frame")
    expect_error(quick_summary(list(a = 1)), "data frame")
  })
})
