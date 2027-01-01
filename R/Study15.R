w <- c(A = 0.7, B = 0.3)
r <- c(B = -0.01, A = 0.02)
aligned <- w[names(r)]
print(aligned)
print(sum(aligned * r))
