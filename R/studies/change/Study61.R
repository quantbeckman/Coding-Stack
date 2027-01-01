cut <- -0.02
p <- pnorm(cut, mean = 0, sd = 0.01,
           lower.tail = FALSE)
print(round(p, 6))
print(round(1 - p, 6))
