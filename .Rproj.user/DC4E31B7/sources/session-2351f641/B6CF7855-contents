alfa.mnmix <- function(y, g, a = seq(-1, 1, by = 0.1), model = "normal", nu = 1, nstart = 10,
                       maxiter = 1000, tol = 1e-4) {
  if ( any(y == 0) )  stop("the data contain zeros, so the log-likelihood cannot be computed")
  p <- dim(y)[1]  ;  D <- dim(y)[2]  ;  n <- dim(y)[3]  ;  d <- D - 1
  ll <- rep( -Inf, length(a) )
  names(ll) <- a
  best <- NULL  ;  best.ll <- -Inf  ;  best.a <- NA

  for ( i in seq_along(a) ) {
    x <- array( dim = c(p, d, n) )
    jac <- 0
    for ( r in 1:p ) {
      trans <- Compositional::alfa( t(y[r, , ]), a[i] )
      x[r, , ] <- t( trans$aff )
      jac <- jac + trans$sa
    }
    vx <- matrix(x, ncol = n)  ## each column is a vectorised matrix

    for ( j in 1:max(1, nstart) ) {
      ## initial centres: k-means, or g randomly chosen matrices
      if ( nstart == 0 ) {
        cen <- t( kmeans( t(vx), g, nstart = 10 )$centers )
      } else  cen <- vx[, sample(n, g), drop = FALSE]
      init <- list( centers = array( cen, dim = c(p, d, g) ), U = array( diag(p), dim = c(p, p, g) ) )
      ## miniter is necessary, otherwise MixMatrix may stop after only 5 iterations
      mod <- try( MixMatrix::matrixmixture(x, K = g, init = init, model = model, nu = nu,
                                           iter = maxiter, tolerance = tol, convergence = FALSE,
                                           miniter = min(100, maxiter)), silent = TRUE )
      l <- if ( inherits(mod, "try-error") )  NA  else  .mix.loglik(mod, x) + jac
      ## matrixmixture overflows with well separated clusters, use hard assignments instead
      if ( !is.finite(l) ) {
        mod <- try( .mix.hard(x, cen, model = model, nu = nu, maxiter = maxiter), silent = TRUE )
        if ( inherits(mod, "try-error") )  next
        l <- .mix.loglik(mod, x) + jac
      }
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
  cl <- max.col(mod$mod$posterior, ties.method = "first")

  list(alfa = best.a, loglik = best.ll, bic = bic, cl = cl, mod = best)
}



## Classification EM: each cluster is fitted via MixMatrix and the observations are re-assigned
.mix.hard <- function(x, cen, model = "normal", nu = 1, maxiter = 1000) {
  p <- dim(x)[1]  ;  q <- dim(x)[2]  ;  n <- dim(x)[3]  ;  K <- dim(cen)[2]
  vx <- matrix(x, ncol = n)
  dis <- sapply( 1:K, function(k)  colSums( (vx - cen[, k])^2 ) )
  cl <- max.col( -matrix(dis, ncol = K), ties.method = "first" )
  mod <- list( prior = rep(1/K, K), K = K, N = n, centers = array( dim = c(p, q, K) ),
               U = array( dim = c(p, p, K) ), V = array( dim = c(q, q, K) ), posterior = NULL,
               pi = NULL, nu = rep(nu, length.out = K), convergence = FALSE, model = model )

  for ( it in 1:maxiter ) {
    nk <- tabulate(cl, K)
    if ( min(nk) < p/q + q/p + 1 )  stop("a cluster has too few observations")
    mod$pi <- nk / n
    for ( k in 1:K ) {
      xk <- x[, , cl == k, drop = FALSE]
      if ( model == "t" ) {
        fit <- MixMatrix::MLmatrixt(xk, df = mod$nu[k], fixed = TRUE)
      } else  fit <- MixMatrix::MLmatrixnorm(xk)
      mod$centers[, , k] <- fit$mean
      mod$U[, , k] <- fit$U
      mod$V[, , k] <- fit$V * fit$var
    }
    lf <- .mix.logdens(mod, x)
    newcl <- max.col(lf, ties.method = "first")
    if ( all(newcl == cl) ) {
      mod$convergence <- TRUE
      break
    }
    cl <- newcl
  }

  post <- exp( lf - Rfast::rowMaxs(lf, value = TRUE) )
  mod$posterior <- post / Rfast::rowsums(post)
  mod$iter <- it
  mod$logLik <- .mix.loglik(mod, x)
  class(mod) <- "MixMatrixModel"
  mod
}


## log of the mixing proportion plus the log-density, for each observation and cluster
.mix.logdens <- function(mod, x) {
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
  lf
}


.mix.loglik <- function(mod, x) {
  lf <- .mix.logdens(mod, x)
  m <- Rfast::rowMaxs(lf, value = TRUE)
  sum( m + log( Rfast::rowsums( exp(lf - m) ) ) )
}
