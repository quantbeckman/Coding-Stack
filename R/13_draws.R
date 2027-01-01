mu <- 0
sigma <- 0.01
cut <- -0.02
p <- pnorm(cut, mean = mu, sd = sigma)
print(p)
print(qnorm(p, mean = mu, sd = sigma))
set.seed(31)
x <- rnorm(10000, mean = mu, sd = sigma)
est <- mean(x < cut)
print(est)
print(sqrt(p * (1 - p) / length(x)))
print(quantile(x, probs = 0.025))
