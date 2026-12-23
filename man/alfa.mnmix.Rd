\name{alfa.mnmix}
\alias{alfa.mnmix}
\title{
Matrix mixture models for compositional data using the \eqn{\alpha}-transformation
}

\description{
Matrix mixture models for compositional data using the \eqn{\alpha}-transformation.
}

\usage{
alfa.mnmix(y, g, a = seq(-1, 1, by = 0.1), model = "normal", nu = 1,
nstart = 10, maxiter = 1000, tol = 1e-4)
}

\arguments{
\item{y}{
An array where each matrix contains compositional data without zero values.
}
\item{g}{
How many clusters to create.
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
\item{nstart}{
Number of random restarts to try and fit the model.
}
\item{maxiter}{
The maximum number of iterations to try.
}
\item{tol}{
The tolerance value to terminate the EM algorithm.
}
}

\details{
The \eqn{\alpha}-transformation is applied and then a matrix normal or matrix t
mixture model is fitted.
}

\value{
A list including:
\item{alfa}{
The optimal vlaue of \eqn{\alpha} selected.
}
\item{loglik}{
The log-likelihod of the model.
}
\item{bic}{
The BIC of the model.
}
\item{cl}{
A numerical vector with the estimated class of each oservation.
}
\item{mod}{
The output of the matrix normal or matrix t model based clustering as returned by
the package \bold{MixMatrix}.
}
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
\code{\link{bic.alfa.mnmix}, \link{alfa.mnlda}
}
}

\examples{
y1 <- MixMatrix::rmatrixnorm(
n = 50, mean = matrix(c(10, 5, 10, 5, 10, 15), nrow = 2),
L = matrix(c(2, 1, 0, .1), nrow = 2), list = FALSE)
y2 <- MixMatrix::rmatrixnorm(
n = 50, mean = matrix(c(11, 6, 11, 6, 11, 14), nrow = 2),
L = matrix(c(2, 1, 0, .1), nrow = 2), list = FALSE)
y1 <- abs(y1)
y2 <- abs(y2)
y <- array(c(y1, y2), dim = c(dim(y1)[1:2], dim(y1)[3] + dim(y2)[3]))
dm <- dim(y)
z <- matrix( aperm(y, c(1, 3, 2)), ncol = dm[2] )     ## (p * n) x D
z <- z / rowSums(z)
y <- aperm( array(z, dim = dm[c(1, 3, 2)]), c(1, 3, 2) )
mod <- alfa.mnmix(y, g = 2, a = c(0, 0.5, 1))
}

