d <- data.frame(
  symbol = c("A", "B", "C", "D"),
  group = factor(c("bank", "tech", "bank", "tech")),
  ret = c(0.01, 0.04, -0.03, 0)
)
m <- aggregate(ret ~ group, data = d, FUN = mean)
out <- list(data = d, means = m, unit = "decimal")
print(out["means"])
print(out[["means"]])
print(levels(d$group))
str(out)
