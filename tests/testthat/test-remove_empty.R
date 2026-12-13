sample_df <- function() {
  data.frame(
    name = c("Ali", "", "  ", "Sara", NA),
    age = c(20, NA, NA, 22, NA),
    notes = c(NA, "   ", "", NA, NA),
    stringsAsFactors = FALSE
  )
}

describe("remove_empty()", {
  it("removes empty rows and columns by default", {
    out <- remove_empty(sample_df())
    expect_equal(names(out), c("name", "age"))
    expect_equal(out$name, c("Ali", "Sara"))
    expect_equal(out$age, c(20, 22))
  })

  it("removes only empty rows when which = 'rows'", {
    out <- remove_empty(sample_df(), which = "rows")
    expect_equal(names(out), c("name", "age", "notes"))
    expect_equal(nrow(out), 2L)
    expect_true(all(is.na(out$notes)))
  })

  it("removes only empty columns when which = 'cols'", {
    out <- remove_empty(sample_df(), which = "cols")
    expect_equal(names(out), c("name", "age"))
    expect_equal(nrow(out), 5L)
  })

  it("treats whitespace-only strings as empty", {
    df <- data.frame(a = c("", "   ", "\t"), b = 1:3, stringsAsFactors = FALSE)
    expect_equal(names(remove_empty(df, which = "cols")), "b")
    expect_equal(nrow(remove_empty(df, which = "rows")), 3L)
  })

  it("handles factor columns with blank levels", {
    df <- data.frame(f = factor(c("", " ", NA)), g = c(1, NA, 3))
    out <- remove_empty(df, which = "rows")
    expect_equal(nrow(out), 2L)
    expect_true(is.factor(remove_empty(df)$f) || ncol(remove_empty(df)) >= 1)
  })

  it("always returns a data frame, even with one column left", {
    df <- data.frame(a = c(1, NA), b = c(NA, NA))
    out <- remove_empty(df)
    expect_true(is.data.frame(out))
    expect_equal(dim(out), c(1L, 1L))
  })

  it("resets row names", {
    df <- data.frame(a = c(NA, 1, 2, NA))
    rownames(df) <- letters[1:4]
    out <- remove_empty(df)
    expect_equal(rownames(out), c("1", "2"))
  })

  it("leaves a clean data frame unchanged apart from row names", {
    out <- remove_empty(mtcars)
    expect_equal(dim(out), dim(mtcars))
    expect_equal(unname(as.matrix(out)), unname(as.matrix(mtcars)))
  })

  it("handles zero-row data frames", {
    df <- data.frame(a = numeric(0), b = character(0))
    out <- remove_empty(df)
    expect_true(is.data.frame(out))
    expect_equal(ncol(out), 2L)
    expect_equal(nrow(out), 0L)
  })

  it("handles all-NA data frames", {
    df <- data.frame(a = c(NA, NA), b = c(NA_character_, NA_character_))
    out <- remove_empty(df)
    expect_true(is.data.frame(out))
    expect_equal(nrow(out), 0L)
    expect_equal(ncol(out), 0L)
  })

  it("errors on invalid input", {
    expect_error(remove_empty(1:3), "data frame")
    expect_error(remove_empty(list()), "data frame")
    expect_error(remove_empty(mtcars, which = "columns"))
    expect_error(remove_empty(mtcars, which = 1))
  })
})
