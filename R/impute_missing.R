impute_missing <- function(df, numeric_method = c("median", "mean"), character_fill = "Unknown") {
  if (!is.data.frame(df)) {
    stop("`df` must be a data frame.", call. = FALSE)
  }
  numeric_method <- match.arg(numeric_method)
  if (!is.character(character_fill) || length(character_fill) != 1 || is.na(character_fill)) {
    stop("`character_fill` must be a single, non-NA string.", call. = FALSE)
  }

  for (j in seq_len(ncol(df))) {
    x <- df[[j]]

    if (is.numeric(x) && !is.factor(x)) {
      if (anyNA(x)) {
        if (all(is.na(x))) {
          warning(
            sprintf("Column '%s' is entirely NA; left unchanged.", names(df)[j]),
            call. = FALSE
          )
        } else {
          fill <- if (numeric_method == "median") {
            median(x, na.rm = TRUE)
          } else {
            mean(x, na.rm = TRUE)
          }
          # Keep integer columns as integers when the fill value is a whole number
          if (is.integer(x)) {
            if (fill == round(fill)) {
              fill <- as.integer(fill)
            } else {
              x <- as.numeric(x)
            }
          }
          x[is.na(x)] <- fill
          df[[j]] <- x
        }
      }
    } else if (is.character(x)) {
      missing <- is.na(x) | grepl("^\\s*$", x)
      x[missing] <- character_fill
      df[[j]] <- x
    } else if (is.factor(x)) {
      xc <- as.character(x)
      missing <- is.na(xc) | grepl("^\\s*$", xc)
      if (any(missing)) {
        levs <- levels(x)
        if (!(character_fill %in% levs)) {
          levs <- c(levs, character_fill)
        }
        # Drop whitespace-only levels that are no longer used
        xc[missing] <- character_fill
        df[[j]] <- factor(xc, levels = levs[!grepl("^\\s*$", levs) | levs %in% xc])
      }
    }
  }

  df
}
