x <- matrix(c(1, 2, 3, 4), nrow = 2)
w <- diag(c(2, 3))
out <- x %*% w
print(out)
print(sum(out))
