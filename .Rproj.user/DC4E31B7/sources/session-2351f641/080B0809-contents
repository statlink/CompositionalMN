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
A matrix with the compositional data.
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
A log-ratio transformation is applied and then a Gaussian mixture model is constructed.
}

\value{
A list including:
\item{mu}{
A matrix where each row corresponds to the mean vector of each cluster.
}
\item{su}{
An array containing the covariance matrix of each cluster.
}
\item{prob}{
The estimated mixing probabilities.
}
\item{est}{
The estimated cluster membership values.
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
\code{\link{bic.alfamixnorm}
}
}

\examples{
\donttest{
x <- as.matrix(iris[, 1:4])
x <- x/ rowSums(x)
mod1 <- alfa.mix.norm(x, 3, 0.4, model = "EII" )
mod2 <- alfa.mix.norm(x, 4, 0.7, model = "VII")
}
}

