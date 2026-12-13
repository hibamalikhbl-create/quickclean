\name{remove_empty}
\alias{remove_empty}
\title{Remove Empty Rows and Columns}
\description{
Removes rows and/or columns of a data frame that are entirely empty. A value
counts as empty if it is \code{NA} or, for character and factor columns, a
string made only of whitespace (such as \code{""} or \code{"   "}).
}
\usage{
remove_empty(df, which = c("both", "rows", "cols"))
}
\arguments{
\item{df}{A data frame.}
\item{which}{What to remove: \code{"both"} (the default) removes empty rows
and empty columns, \code{"rows"} removes only empty rows, and \code{"cols"}
removes only empty columns.}
}
\value{
A data frame with the empty rows and/or columns removed. Row names are reset
to \code{1, 2, ...}.
}
\examples{
df <- data.frame(
  name = c("Ali", "", NA, "Sara"),
  age = c(20, NA, NA, 22),
  notes = c(NA, "   ", NA, NA),
  stringsAsFactors = FALSE
)
remove_empty(df)
remove_empty(df, which = "rows")
remove_empty(df, which = "cols")
}
