d <- data.frame(
  market = c(-0.02, -0.01, 0, 0.01, 0.02, 0.01),
  fund = c(-0.025, -0.009, 0.001, 0.015, 0.023, 0.011)
)
fit <- lm(fund ~ market, data = d[1:5, ])
print(coef(fit))
print(residuals(fit))
test <- d[6, , drop = FALSE]
expected <- predict(fit, newdata = test)
print(expected)
print(test$fund - expected)
