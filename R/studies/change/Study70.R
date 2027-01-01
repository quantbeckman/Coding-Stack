x <- 1:6
y <- c(3, 2, 5, 7, 6, 9)
fit <- lm(y ~ x)
new <- data.frame(x = 3)
band <- predict(fit, newdata = new,
                interval = "prediction")
print(round(band, 3))
