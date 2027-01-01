d <- data.frame(m = c(-1, 0, 1, 2),
                y = c(-1, 1, 2, 5))
fit <- lm(y ~ m, data = d)
new <- data.frame(m = c(0, 1))
print(round(coef(fit), 2))
print(round(predict(fit, newdata = new), 2))
