history <- data.frame(
  market = c(-2, -1, 0, 1, 2),
  fund = c(-2.5, -0.9, 0.1, 1.5, 2.3)
)
model <- lm(fund ~ market, data = history)
cases <- data.frame(
  market = c(-1, 0, 1)
)
fitted <- predict(model, newdata = cases)
cat(sprintf("%+.1f -> %+.1f\n",
            cases$market, fitted), sep = "")
