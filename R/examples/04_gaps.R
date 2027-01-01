p <- c(100, 102, NA_real_, 99, 101)
r <- p[-1] / p[-length(p)] - 1
ok <- is.finite(r)
print(r)
print(which(ok))
print(sum(ok))
print(mean(r, na.rm = TRUE))
print(r[ok & r > 0])
print(anyNA(r))
