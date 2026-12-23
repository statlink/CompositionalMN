\name{alfa.mnlda}
\alias{alfa.mnlda}
\alias{alfa.mnqda}
\title{
Discriminant analysis for compositional data using the \eqn{\alpha}-transformation
}

\description{
Discriminant analysis for compositional data using the \eqn{\alpha}-transformation.
}

\usage{
alfa.mnlda(ynew, y, ina, a = seq(-1, 1, by = 0.1), model = "normal", nu = 1)
alfa.mnqda(ynew, y, ina, a = seq(-1, 1, by = 0.1), model = "normal", nu = 1)
}

\arguments{
\item{ynew}{
An array where each matrix contains the new compositional data whose group is to
be predicted. Zero values are allowed as no Jacobian is computed.
}
\item{y}{
An array where each matrix contains compositional data. Zero values are allowed
as no Jacobian is computed.
}
\item{ina}{
A numerical vector or a factor variable denoting the groups.
}
\item{a}{
The value of the power transformation, it has to be between -1 and 1.
If zero values are present it has to be greater than 0. If \eqn{\alpha=0}
the isometric log-ratio transformation is applied.
}
\item{model}{
The type of model to be used, "normal" or "t".
}
\item{nu}{
The degrees of freedom if model = "t". The default number is 1, corresponding
to the Cauchy distribution.
}
}

\details{
The \eqn{\alpha}- transformation is applied and then linear or quadratic discriminant
analysis is performed using the matrix normal or the matrix t distribution.
}

\value{
A matrix whereeach column denotes the predicted class for the different values of
\eqn{\alpha}.
}

\references{
Thompson G. Z., Maitra R., Meeker W. Q. and Bastawros A. F. (2020).
Classification with the matrix-variate-t distribution.
Journal of Computational and Graphical Statistics, 29(3): 668--674.

Viroli C. (2011). Finite Mixtures of Matrix Normal Distributions for Classifying Three-Way Data.
Statistics and Computing 21 (4): 511--22.

Tsagris M.T., Preston S. and Wood A.T.A. (2011). A data-based power transformation for compositional data.
In Proceedings of the 4th Compositional Data Analysis Workshop, Girona, Spain.
https://arxiv.org/pdf/1106.1451.pdf
}

\author{
Michail Tsagris.

R implementation and documentation: Michail Tsagris \email{mtsagris@uoc.gr}.
}
%\note{
%%  ~~further notes~~
%}

\seealso{
\code{\link{bic.alfamixnorm}
}
}

\examples{
\donttest{
x <- as.matrix(iris[, 1:4])
x <- x/ rowSums(x)
}
}

