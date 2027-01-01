x <- cbind(A = c(3, 5, 1),
           B = c(8, 2, 7))
out <- apply(x, 2, max)
print(out)
print(length(out))
