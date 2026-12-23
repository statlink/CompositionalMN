\name{bic.alfa.mnmix}
\alias{bic.alfa.mnmix}
\title{
Mixture model selection with the alpha-transformation using BIC/ICL
}

\description{
Mixture model selection with the \eqn{\alpha}-transformation using BIC/ICL.
}

\usage{
bic.alfa.mnmix(y, G = 1:5, a = seq(-1, 1, by = 0.1), model = "normal", nu = 1,
nstart = 10, maxiter = 1000, tol = 1e-4, graph = TRUE)
}

\arguments{
\item{y}{
An array where each matrix contains compositional data without zero values.
}
\item{G}{
A vector with the number of possible clusters to consider.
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
\item{graph}{
A boolean variable, TRUE or FALSE specifying whether a graph should be drawn or not.
}
}

\details{
The \eqn{\alpha}-transformation is applied and then a matrix normal or matrix t
mixture model is fitted. BIC or ICL is used to identify the number of components.
}

\value{
A data frame with the name of the optimal model, and its BIC and ICL values,
for each value of \eqn{\alpha}.

If graph is set equal to TRUE a plot with the ICL of the best model at
each value of \eqn{\alpha}.
}

\references{
Thompson G. Z., Maitra R., Meeker W. Q. and Bastawros A. F. (2020).
Classification with the matrix-variate-t distribution.
Journal of Computational and Graphical Statistics, 29(3): 668--674.

Viroli C. (2011). Finite Mixtures of Matrix Normal Distributions for Classifying Three-Way Data.
Statistics and Computing 21 (4): 511--22.

Tsagris M.T., Preston S. and Wood A.T.A. (2011). A data-based power transformation for
compositional data. In Proceedings of the 4th Compositional Data Analysis Workshop, Girona, Spain.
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
\code{\link{alfa.mnmix}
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
mod <- bic.alfa.mnmix(y, G = 1:3, a = c(0, 0.5, 1))
}

