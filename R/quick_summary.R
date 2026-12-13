quick_summary <- function(df) {
  if (!is.data.frame(df)) {
    stop("`df` must be a data frame.", call. = FALSE)
  }

  n <- nrow(df)
  p <- ncol(df)
  nms <- names(df)
  if (is.null(nms)) {
    nms <- character(p)
  }

  col_type <- function(x) {
    cls <- class(x)
    paste(cls, collapse = "/")
  }

  stat_or_na <- function(x, fun) {
    if (!is.numeric(x) || is.factor(x) || all(is.na(x))) {
      return(NA_real_)
    }
    as.numeric(fun(x))
  }

  out <- data.frame(
    column = nms,
    type = vapply(df, col_type, character(1), USE.NAMES = FALSE),
    n_missing = vapply(df, function(x) sum(is.na(x)), integer(1), USE.NAMES = FALSE),
    pct_missing = numeric(p),
    n_unique = vapply(df, function(x) length(unique(x[!is.na(x)])), integer(1), USE.NAMES = FALSE),
    mean = vapply(df, function(x) stat_or_na(x, function(v) mean(v, na.rm = TRUE)), numeric(1), USE.NAMES = FALSE),
    median = vapply(df, function(x) stat_or_na(x, function(v) median(v, na.rm = TRUE)), numeric(1), USE.NAMES = FALSE),
    sd = vapply(df, function(x) stat_or_na(x, function(v) sd(v, na.rm = TRUE)), numeric(1), USE.NAMES = FALSE),
    stringsAsFactors = FALSE
  )

  if (p > 0) {
    out$pct_missing <- if (n == 0) {
      rep(0, p)
    } else {
      round(100 * out$n_missing / n, 2)
    }
  }
  rownames(out) <- NULL
  out
}
