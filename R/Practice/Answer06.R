r <- matrix(c(4, 8, 0, 0), nrow = 2)
w <- c(0.75, 0.25)
by_column <- sweep(r, 2, w, "*")
naive <- r * w
cat("columns", rowSums(by_column), "\n")
cat("recycled", rowSums(naive), "\n")
stopifnot(isTRUE(all.equal(
  rowSums(by_column), drop(r %*% w)
)))
