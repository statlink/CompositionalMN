alfa.mnmix <- function(y, g, a = seq(-1, 1, by = 0.1), model = "normal", nu = 1, nstart = 10,
                       maxiter = 1000, tol = 1e-4) {
  if ( any(y == 0) )  stop("the data contain zeros, so the log-likelihood cannot be computed")
  p <- dim(y)[1]  ;  D <- dim(y)[2]  ;  n <- dim(y)[3]  ;  d <- D - 1
  ll <- rep( -Inf, length(a) )
  names(ll) <- a
  best <- NULL  ;  best.ll <- -Inf  ;  best.a <- NA
  method <- if (nstart > 0) "random" else "kmeans"

  for ( i in seq_along(a) ) {
    x <- array( dim = c(p, d, n) )
    jac <- 0
    for ( r in 1:p ) {
      trans <- Compositional::alfa( t(y[r, , ]), a[i] )
      x[r, , ] <- t( trans$aff )
      jac <- jac + trans$sa
    }

    ## k-means starting values, computed here because MixMatrix reshapes the array wrongly
    init <- NULL
    if ( nstart == 0 ) {
      km <- kmeans( t( matrix(x, ncol = n) ), g, nstart = 10 )
      init <- list( centers = array( t(km$centers), dim = c(p, d, g) ),
                    U = array( diag(p), dim = c(p, p, g) ) )
    }

    ## miniter is necessary, otherwise MixMatrix may stop after only 5 iterations
    for ( j in 1:max(1, nstart) ) {
      mod <- try( MixMatrix::matrixmixture(x, K = g, init = init, model = model, nu = nu,
                                           iter = maxiter, tolerance = tol, convergence = FALSE,
                                           miniter = min(100, maxiter), centermethod = method), silent = TRUE )
      if ( inherits(mod, "try-error") )  next
      l <- .mix.loglik(mod, x) + jac
      if ( is.finite(l) ) {
        ll[i] <- max(ll[i], l)
        if ( l > best.ll ) {
          best.ll <- l  ;  best <- mod  ;  best.a <- a[i]
        }
      }
    }
  }

  if ( is.null(best) )  stop("the model could not be fitted for any value of alpha")
  ## means, U and V of each cluster, mixing proportions, and alpha if estimated
  npar <- g * ( p * d + p * (p + 1)/2 + d * (d + 1)/2 - 1 ) + g - 1 + (length(a) > 1)
  bic <-  -2 * best.ll + npar * log(n)

  list(alfa = best.a, loglik = ll, bic = bic, mod = best)
}



.mix.loglik <- function(mod, x) {
  p <- dim(x)[1] ; q <- dim(x)[2] ; n <- dim(x)[3] ; K <- mod$K
  lf <- matrix(nrow = n, ncol = K)
  for ( k in 1:K ) {
    M <- matrix(mod$centers[, , k], p, q)
    U <- matrix(mod$U[, , k], p, p)
    V <- matrix(mod$V[, , k], q, q)
    if ( mod$model == "t" ) {
      den <- MixMatrix::dmatrixt(x, df = mod$nu[k], mean = M, U = U, V = V, log = TRUE)
    } else  den <- MixMatrix::dmatrixnorm(x, mean = M, U = U, V = V, log = TRUE)
    lf[, k] <- log(mod$pi[k]) + den
  }
  m <- Rfast::rowMaxs(lf, value = TRUE)
  sum( m + log( Rfast::rowsums( exp(lf - m) ) ) )
}
