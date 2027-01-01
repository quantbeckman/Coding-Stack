x <- cbind(A = c(1, 2, 3, 4),
           B = c(2, NA, 6, 8),
           C = c(2, 6, NA, 4))
s <- cov(x, use = "pairwise.complete.obs")
print(round(s, 2))
