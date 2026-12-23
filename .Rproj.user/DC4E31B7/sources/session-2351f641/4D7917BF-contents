bic.alfa.mnmix <- function(y, G = 1:5, a = seq(-1, 1, by = 0.1), model = "normal", nu = 1,
                           nstart = 10, maxiter = 1000, tol = 1e-4, graph = TRUE) {

  if ( any(y == 0) )  stop("the data contain zeros, so the log-likelihood cannot be computed")

  info <- matrix(nrow = length(G), ncol = 3)
  rownames(info) <- paste("K=", G, sep = "")
  colnames(info) <- c("alfa", "bic", "icl")

  for ( i in seq_along(G) ) {
    modi <- try( CompositionalMN::alfa.mnmix(y, g = G[i], a = a, model = model, nu = nu, nstart = nstart,
                                             maxiter = maxiter, tol = tol), silent = TRUE )
    if ( inherits(modi, "try-error") ) {
      warning( paste("the model with", G[i], "components could not be fitted") )
      next
    }
    w <- modi$mod$posterior
    w[w == 0] <- NA
    info[i, 1] <- modi$alfa
    info[i, 2] <- modi$bic
    info[i, 3] <- info[i, 2] - 2 * sum( w * log(w), na.rm = TRUE )
  }

  if ( graph  &  any( is.finite(info[, 3]) ) ) {
    plot( G, info[, 3], pch = 16, xlab = "Number of components",ylab = "ICL values",
          cex.lab = 1.2, cex.axis = 1.2, xaxt = "n" )
    axis(1, at = G, labels = G)
    abline(v = G, col = "lightgrey", lty = 2)
    abline(h = seq( min(info[, 3], na.rm = TRUE), max(info[, 3], na.rm = TRUE), length = 10 ), col = "lightgrey", lty = 2)
    points(G, info[, 3], pch = 16)
    lines(G, info[, 3], lwd = 2)
  }

  info
}
