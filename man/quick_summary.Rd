\name{quick_summary}
\alias{quick_summary}
\title{Quick Per-Column Summary}
\description{
Builds a compact summary table with one row per column of a data frame,
showing the column name, its type, the number and percentage of missing
values, the number of unique non-missing values, and the mean, median and
standard deviation for numeric columns.
}
\usage{
quick_summary(df)
}
\arguments{
\item{df}{A data frame to summarise.}
}
\value{
A data frame with one row per column of \code{df} and the columns:
\describe{
\item{column}{The column name.}
\item{type}{The class of the column (classes joined with \code{/}).}
\item{n_missing}{The number of \code{NA} values.}
\item{pct_missing}{The percentage of \code{NA} values, rounded to 2 decimals
(\code{0} for data frames with zero rows).}
\item{n_unique}{The number of distinct non-missing values.}
\item{mean}{The mean (ignoring \code{NA}) for numeric columns, otherwise \code{NA}.}
\item{median}{The median (ignoring \code{NA}) for numeric columns, otherwise \code{NA}.}
\item{sd}{The standard deviation (ignoring \code{NA}) for numeric columns, otherwise \code{NA}.}
}
}
\examples{
quick_summary(iris)
quick_summary(mtcars)

df <- data.frame(x = c(1, 2, NA, 4), y = c("a", "b", "a", NA))
quick_summary(df)
}
