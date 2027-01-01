risk <- function(x) {
  stopifnot(is.numeric(x), length(x) >= 2, all(is.finite(x)))
  structure(list(n = length(x), vol = sd(x)), class = "risk")
}
print.risk <- function(x, ...) {
  cat(sprintf("n = %d, volatility = %.2f%%\n", x$n, 100 * x$vol))
  invisible(x)
}
obj <- risk(c(0.01, -0.01, 0))
print(obj)
print(obj$vol)
print(class(obj))
