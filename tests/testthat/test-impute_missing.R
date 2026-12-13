describe("impute_missing()", {
  it("fills numeric NA with the median by default", {
    df <- data.frame(x = c(1, 3, NA, 10))
    expect_equal(impute_missing(df)$x, c(1, 3, 3, 10))
  })

  it("fills numeric NA with the mean when requested", {
    df <- data.frame(x = c(1, 2, NA, 6))
    expect_equal(impute_missing(df, numeric_method = "mean")$x, c(1, 2, 3, 6))
  })

  it("keeps integer columns integer when the fill is whole", {
    df <- data.frame(x = c(1L, 3L, NA, 5L))
    out <- impute_missing(df)
    expect_type(out$x, "integer")
    expect_equal(out$x, c(1L, 3L, 3L, 5L))
  })

  it("replaces NA and whitespace-only strings in character columns", {
    df <- data.frame(s = c("a", NA, "", "   "), stringsAsFactors = FALSE)
    expect_equal(impute_missing(df)$s, c("a", "Unknown", "Unknown", "Unknown"))
    expect_equal(impute_missing(df, character_fill = "N/A")$s,
                 c("a", "N/A", "N/A", "N/A"))
  })

  it("handles factor columns and keeps them as factors", {
    df <- data.frame(f = factor(c("a", NA, "b", "a")))
    out <- impute_missing(df)
    expect_true(is.factor(out$f))
    expect_equal(as.character(out$f), c("a", "Unknown", "b", "a"))
    expect_true("Unknown" %in% levels(out$f))
    expect_false(anyNA(out$f))
  })

  it("uses an existing level when character_fill is already a level", {
    df <- data.frame(f = factor(c("Unknown", NA, "b")))
    out <- impute_missing(df)
    expect_equal(levels(out$f), c("Unknown", "b"))
    expect_equal(as.character(out$f), c("Unknown", "Unknown", "b"))
  })

  it("warns gently and leaves all-NA numeric columns unchanged", {
    df <- data.frame(x = c(NA_real_, NA_real_), y = c(1, NA))
    expect_warning(out <- impute_missing(df), "entirely NA")
    expect_true(all(is.na(out$x)))
    expect_equal(out$y, c(1, 1))
  })

  it("leaves logical columns unchanged", {
    df <- data.frame(l = c(TRUE, NA, FALSE))
    expect_equal(impute_missing(df)$l, c(TRUE, NA, FALSE))
  })

  it("handles zero-row data frames", {
    df <- data.frame(x = numeric(0), s = character(0))
    out <- impute_missing(df)
    expect_equal(dim(out), c(0L, 2L))
  })

  it("does not change complete data", {
    expect_equal(impute_missing(mtcars), mtcars)
  })

  it("errors on invalid input", {
    expect_error(impute_missing(1:3), "data frame")
    expect_error(impute_missing(mtcars, numeric_method = "mode"))
    expect_error(impute_missing(mtcars, character_fill = NA_character_), "character_fill")
    expect_error(impute_missing(mtcars, character_fill = c("a", "b")), "character_fill")
    expect_error(impute_missing(mtcars, character_fill = 1), "character_fill")
  })
})
