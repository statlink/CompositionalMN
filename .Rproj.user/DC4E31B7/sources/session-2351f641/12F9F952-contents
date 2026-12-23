\name{cv.alfa.mnda}
\alias{cv.alfa.mnda}
\alias{cv.alfa.mnda}
\title{
Cross-validation for the discriminant analysis with compositional data using the \eqn{\alpha}-transformation.
}

\description{
Cross-validation for the discriminant analysis with compositional data using the \eqn{\alpha}-transformation.
}

\usage{
cv.alfa.mnda(y, ina, a = seq(-1, 1, by = 0.1), type = "lda", model = "normal",
nu = 1, nfolds = 10, folds = NULL, stratified = TRUE, graph = TRUE)
}

\arguments{
\item{y}{
A matrix with the available compositional data. Zeros are allowed.
}
\item{ina}{
A group indicator variable for the compositional data.
}
\item{a}{
A vector with a grid of values of the power transformation, it has to be between -1 and 1.
If zero values are present it has to be greater than 0. If \eqn{\alpha=0} the isometric
log-ratio transformation is applied.
}
\item{type}{
Is it linear discriminant analysis ("lda") or quadratic discriminant analysis ("qda")?
}
\item{model}{
The type of model to be used, "normal" or "t".
}
\item{nu}{
The degrees of freedom if model = "t". The default number is 1, corresponding
to the Cauchy distribution.
}
\item{nfolds}{
The number of folds. Set to 10 by default.
}
\item{folds}{
If you have the list with the folds supply it here. You can also leave it NULL
and it will create folds.
}
\item{stratified}{
Do you want the folds to be created in a stratified way? TRUE or FALSE.
}
\item{graph}{
If graph is TRUE (default value) a plot will appear.
}
}

\details{
A k-fold cross-validation is performed.
}

\value{
A list including:
\item{per}{
The performance of the fda in each fold for each value of \eqn{\alpha}.
}
\item{performance}{
The average performance for each value of \eqn{\alpha}.
}
\item{opt_a}{
The optimal value of \eqn{\alpha}.
}
}

\references{
Thompson G. Z., Maitra R., Meeker W. Q. and Bastawros A. F. (2020).
Classification with the matrix-variate-t distribution.
Journal of Computational and Graphical Statistics, 29(3): 668--674.

Viroli C. (2011). Finite Mixtures of Matrix Normal Distributions for Classifying Three-Way Data.
Statistics and Computing 21 (4): 511--22.

Friedman Jerome, Trevor Hastie and Robert Tibshirani (2009).
The elements of statistical learning, 2nd edition. Springer, Berlin

Tsagris M.T., Preston S. and Wood A.T.A. (2016).
Improved classification for compositional data using the \eqn{\alpha}-transformation.
Jounal of Classification, 33(2):243-261.

Tsagris M.T., Preston S. and Wood A.T.A. (2011). A data-based power transformation for
compositional data.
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
\code{ \link{alfa.mnqda}, \link{alfa.mnmix}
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
ina <- rep(1:2, each = 50)
mod <- cv.alfa.mnlda(y, y, ina, a = seq(0, 1, by = 0.1) )
}
