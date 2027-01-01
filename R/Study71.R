x <- list(A = c(1, 2, 3), B = c(2, 7))
out <- lapply(x, function(p) diff(p))
print(lengths(out))
print(unlist(out, use.names = FALSE))
