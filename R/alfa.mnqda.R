alfa.mnqda <- function(ynew, y, ina, a = seq(-1, 1, by = 0.1), model = "normal", nu = 1) {

  if ( any(y == 0) )  stop("the data contain zeros, so the log-likelihood cannot be computed")
  p <- dim(y)[1]  ;  D <- dim(y)[2]  ;  n <- dim(y)[3]  ;  d <- D - 1

  ll <- rep( -Inf, length(a) )
  names(ll) <- a
  best <- NULL  ;  best.ll <- -Inf  ;  best.a <- NA
  prior <- table(ina) / n

  pn <- dim(ynew)[1]  ;   nn <- dim(ynew)[3]
  est <- matrix( nrow = nn, ncol = length(a) )
  colnames(est) <- paste("a=", a, sep = "")

  for ( i in seq_along(a) ) {
    x <- array( dim = c(p, d, n) )
    for ( r in 1:p ) {
      trans <- Compositional::alfa( t(y[r, , ]), a[i] )
      x[r, , ] <- t( trans$aff )
    }

    xnew <- array( dim = c(pn, d, nn) )
    for ( r in 1:pn ) {
      trans <- Compositional::alfa( t(ynew[r, , ]), a[i] )
      xnew[r, , ] <- t( trans$aff )
    }

    mod <- MixMatrix::matrixqda(x, grouping = ina, prior = prior, tol = 1e-04, method = model, nu = nu)
    est[, i] <- predict(mod, newdata = xnew, prior = mod$prior)$class
  }
  est

}
