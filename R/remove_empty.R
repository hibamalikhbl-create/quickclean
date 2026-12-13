remove_empty <- function(df, which = c("both", "rows", "cols")) {
  if (!is.data.frame(df)) {
    stop("`df` must be a data frame.", call. = FALSE)
  }
  which <- match.arg(which)

  is_empty_value <- function(x) {
    if (is.factor(x)) {
      x <- as.character(x)
    }
    if (is.character(x)) {
      is.na(x) | grepl("^\\s*$", x)
    } else {
      is.na(x)
    }
  }

  keep_rows <- rep(TRUE, nrow(df))
  keep_cols <- rep(TRUE, ncol(df))

  if (ncol(df) > 0) {
    empty_mat <- vapply(df, is_empty_value, logical(nrow(df)))
    empty_mat <- matrix(empty_mat, nrow = nrow(df), ncol = ncol(df))

    if (which %in% c("both", "rows") && ncol(df) > 0) {
      if (nrow(df) > 0) {
        keep_rows <- !apply(empty_mat, 1, all)
      }
    }
    if (which %in% c("both", "cols")) {
      if (nrow(df) > 0) {
        keep_cols <- !apply(empty_mat, 2, all)
      } else {
        # With zero rows there is no data to judge columns by, so keep them all
        keep_cols <- rep(TRUE, ncol(df))
      }
    }
  }

  out <- df[keep_rows, keep_cols, drop = FALSE]
  rownames(out) <- NULL
  out
}
