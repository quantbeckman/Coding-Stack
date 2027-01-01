d <- data.frame(
  day = c("Mon", "Tue", "Wed", "Thu"),
  volume = c(1, NA, 2, 3),
  ret = c(2, 20, 5, 5)
)
fit <- lm(ret ~ volume, data = d,
          na.action = na.exclude)
e <- residuals(fit)
stopifnot(length(e) == nrow(d))
cat(sprintf("%s %.2f\n", d$day, e), sep = "")
