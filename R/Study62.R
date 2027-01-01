prob <- 0.05
sigma <- 0.02
cut <- qnorm(prob, sd = sigma)
check <- pnorm(cut, sd = sigma)
print(round(cut, 5))
print(check)
