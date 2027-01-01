r <- c(-0.08, -0.01, 0.04, 0.09)
flag <- r < -0.05
clean <- r
clean[flag] <- NA_real_
print(r)
print(clean)
