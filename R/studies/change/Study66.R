set.seed(11)
x <- c(1, 2, 3, 4, 22)
b <- replicate(1000, {
  y <- sample(x, replace = TRUE)
  median(y)
})
print(round(mean(b), 2))
print(round(sd(b), 2))
