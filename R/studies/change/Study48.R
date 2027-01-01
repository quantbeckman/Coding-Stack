x <- matrix(11:19, nrow = 3)
ij <- rbind(c(1, 2), c(3, 1))
out <- x[ij[, 1], ij[, 2]]
print(out)
print(length(out))
