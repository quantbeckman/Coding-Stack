r <- c(-0.08, -0.01, 0.04, 0.09)
flag <- r < -0.05
clean <- r
clean[flag] <- -0.05
print(r)
print(clean)
