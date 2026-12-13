describe("clean_names()", {
  it("lowercases names and replaces spaces and punctuation with underscores", {
    df <- data.frame(a = 1, b = 2, c = 3)
    names(df) <- c("First Name", "Age (Years)!", "City-Name")
    expect_equal(names(clean_names(df)), c("first_name", "age_years", "city_name"))
  })

  it("converts dots to underscores", {
    expect_equal(names(clean_names(iris)),
                 c("sepal_length", "sepal_width", "petal_length", "petal_width", "species"))
  })

  it("collapses repeated underscores and strips leading/trailing ones", {
    df <- data.frame(a = 1, b = 2)
    names(df) <- c("__hello   world__", "...x...")
    expect_equal(names(clean_names(df)), c("hello_world", "x"))
  })

  it("prefixes names that start with a digit or are empty", {
    df <- data.frame(a = 1, b = 2, c = 3)
    names(df) <- c("2024 Sales", "!!!", "3rd")
    expect_equal(names(clean_names(df)), c("x_2024_sales", "x_", "x_3rd"))
  })

  it("deduplicates colliding names", {
    df <- data.frame(a = 1, b = 2, c = 3, d = 4)
    names(df) <- c("col", "Col", "col ", "COL!")
    expect_equal(names(clean_names(df)), c("col", "col_2", "col_3", "col_4"))
  })

  it("avoids clashes with names that already look suffixed", {
    df <- data.frame(a = 1, b = 2, c = 3)
    names(df) <- c("col", "col_2", "col")
    out <- names(clean_names(df))
    expect_equal(anyDuplicated(out), 0L)
    expect_equal(out[1:2], c("col", "col_2"))
  })

  it("keeps already clean names unchanged", {
    expect_equal(names(clean_names(mtcars)), names(mtcars))
  })

  it("preserves the data and dimensions", {
    df <- data.frame(a = 1:3, b = 4:6)
    names(df) <- c("A B", "C")
    out <- clean_names(df)
    expect_equal(dim(out), dim(df))
    expect_equal(out[[1]], 1:3)
    expect_true(is.data.frame(out))
  })

  it("handles zero-row and zero-column data frames", {
    df <- data.frame(a = numeric(0), b = character(0))
    names(df) <- c("A B", "C D")
    expect_equal(names(clean_names(df)), c("a_b", "c_d"))
    expect_equal(nrow(clean_names(df)), 0L)
    empty <- data.frame()
    expect_equal(dim(clean_names(empty)), c(0L, 0L))
  })

  it("errors on non-data-frame input", {
    expect_error(clean_names(1:3), "data frame")
    expect_error(clean_names(list(a = 1)), "data frame")
    expect_error(clean_names(NULL), "data frame")
    expect_error(clean_names(matrix(1:4, 2)), "data frame")
  })
})
