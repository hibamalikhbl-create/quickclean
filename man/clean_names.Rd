\name{clean_names}
\alias{clean_names}
\title{Clean Column Names}
\description{
Converts the column names of a data frame to lowercase \code{snake_case}.
Spaces, punctuation and other non-alphanumeric characters are replaced with
underscores, repeated underscores are collapsed, and leading or trailing
underscores are removed. Names that are empty or start with a digit are
prefixed with \code{x_}. If two or more names collide after cleaning, the
duplicates are made unique by appending \code{_2}, \code{_3}, and so on.
}
\usage{
clean_names(df)
}
\arguments{
\item{df}{A data frame whose column names should be cleaned.}
}
\value{
The data frame \code{df} with cleaned, unique column names.
}
\examples{
messy <- data.frame(a = 1:3, b = 4:6, c = 7:9, d = 1:3)
names(messy) <- c("First Name", "Age (Years)!", "2024 Sales", "first.name")
clean_names(messy)

names(clean_names(iris))
}
