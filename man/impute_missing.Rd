\name{impute_missing}
\alias{impute_missing}
\title{Impute Missing Values}
\description{
Fills in missing values in a data frame. In numeric (and integer) columns,
\code{NA} values are replaced with the column median or mean. Numeric columns
that are entirely \code{NA} are left unchanged and a warning is issued. In
character columns, \code{NA} values and whitespace-only strings are replaced
with \code{character_fill}. Factor columns are handled the same way as
character columns and remain factors, with \code{character_fill} added as a
level when needed. Logical and other column types are left unchanged.
}
\usage{
impute_missing(df, numeric_method = c("median", "mean"), character_fill = "Unknown")
}
\arguments{
\item{df}{A data frame.}
\item{numeric_method}{How to fill numeric columns: \code{"median"} (the
default) or \code{"mean"}.}
\item{character_fill}{A single, non-\code{NA} string used to replace missing
or blank values in character and factor columns. Defaults to
\code{"Unknown"}.}
}
\value{
A data frame of the same dimensions as \code{df} with missing values filled in.
}
\examples{
df <- data.frame(
  age = c(20, NA, 30, 40),
  city = c("Karachi", "", NA, "Lahore"),
  group = factor(c("a", NA, "b", "a")),
  stringsAsFactors = FALSE
)
impute_missing(df)
impute_missing(df, numeric_method = "mean", character_fill = "N/A")
}
