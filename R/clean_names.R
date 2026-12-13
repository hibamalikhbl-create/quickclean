#' Clean Column Names
#'
#' Convert the column names of a data frame to lowercase `snake_case`.
#'
#' @param df A data frame whose column names should be cleaned.
#'
#' @return The data frame `df` with cleaned column names.
clean_names <- function(df) {
  if (!is.data.frame(df)) {
    stop("`df` must be a data frame.", call. = FALSE)
  }

  nms <- names(df)
  if (is.null(nms) || length(nms) == 0) {
    return(df)
  }

  nms <- tolower(nms)
  # Replace any run of non-alphanumeric characters (spaces, punctuation, symbols) with "_"
  nms <- gsub("[^[:alnum:]_]+", "_", nms, perl = TRUE)
  nms <- gsub("_+", "_", nms)
  nms <- gsub("^_|_$", "", nms)
  # Prefix with "x_" if the name is empty or starts with a digit
  needs_prefix <- nms == "" | grepl("^[0-9]", nms)
  nms[needs_prefix] <- paste0("x_", nms[needs_prefix])

  # Deduplicate colliding names: "col", "col_2", "col_3", ...
  used <- character(0)
  for (i in seq_along(nms)) {
    candidate <- nms[i]
    k <- 2L
    while (candidate %in% used) {
      candidate <- paste0(nms[i], "_", k)
      k <- k + 1L
    }
    used <- c(used, candidate)
  }

  names(df) <- used
  df
}
