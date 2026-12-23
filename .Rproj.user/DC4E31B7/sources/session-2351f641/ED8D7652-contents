cv.alfa.mnda <- function(y, ina, a = seq(-1, 1, by = 0.1), type = "lda", model = "normal", nu = 1,
                         nfolds = 10, folds = NULL, stratified = TRUE, graph = TRUE) {

  if ( min(y) == 0 )  a <- a[ a > 0 ]   ## if you have zero values, only positive alphas are allowed
  info <- list()
  ina <- as.numeric(ina)
  if ( is.null(folds) )  folds <- CompositionalPDA::makefolds(ina, nfolds = nfolds, stratified = stratified)
  la <- length(a)
  per <- matrix(nrow = la, ncol = nfolds)
  colnames(per) <- paste("Fold=", 1:nfolds, sep = "")
  rownames(per) <- paste("a=", a, sep = "")

  for ( k in 1:nfolds ) {
    test <- y[, ,  folds[[ k ]] ]   ## test sample
    id <- ina[ folds[[ k ]] ] ## groups of test sample
    train <- y[, ,  -folds[[ k ]] ]  ## training sample
    ida <- ina[ -folds[[ k ]] ]   ## groups of training sample
    if ( type == "lda" ) {
      g <- CompositionalMN::alfa.mnlda(test, train, ida, a, model, nu)
    } else  g <- CompositionalMN::alfa.mnqda(test, train, ida, a, model, nu)
    per[, k] <- Rfast::colmeans( g == id )
  }

  performance <- Rfast::rowmeans(per)
  names(performance) <- paste("a=", a, sep = "")

  if ( graph )  {
    plot( a, performance, type = "b", ylim = c( min(performance), max(performance) ),
          ylab = "Estimated performance", xlab = expression( paste(alpha, " values") ),
          cex.lab = 1.2, cex.axis = 1.2)
    abline(v = a, col = "lightgrey", lty = 2)
    abline(h = seq(min(performance), max(performance), length = 10), col = "lightgrey", lty = 2)
    points(a, performance, pch = 16, col = "green")
    lines(a, performance, lwd = 2, col = "green")
  }

  list( per = per, performance = performance, best_a = a[ which.max(performance) ] )
}

