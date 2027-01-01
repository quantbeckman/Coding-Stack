returns <- function(p, pct = FALSE) {
  if (!is.numeric(p) || !is.null(dim(p)) || length(p) < 2) {
    stop("Supply a numeric vector with two or more prices")
  }
  if (any(!is.finite(p)) || any(p <= 0)) {
    stop("Prices must be finite and positive")
  }
  r <- p[-1] / p[-length(p)] - 1
  if (pct) 100 * r else r
}
print(returns(c(50, 51, 49), pct = TRUE))
bad <- tryCatch(returns(c(50, 0)), error = conditionMessage)
print(bad)
