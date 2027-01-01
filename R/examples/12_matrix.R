x <- cbind(A = c(0.02, -0.01, 0, 0.01),
           B = c(-0.01, 0.02, 0, -0.01))
w <- c(B = 0.4, A = 0.6)
w <- w[colnames(x)]
stopifnot(!anyNA(w), abs(sum(w) - 1) < 1e-10)
p <- drop(x %*% w)
s <- cov(x)
v <- drop(t(w) %*% s %*% w)
print(p)
print(s)
print(sqrt(v))
stopifnot(isTRUE(all.equal(v, var(p))))
