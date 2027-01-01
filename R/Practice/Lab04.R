library(data.table)
quotes <- data.table(
  t = c(2L, 8L), ask = c(501L, 504L)
)
quotes[, seen := t]
orders <- data.table(t = c(1L, 5L, 8L))
m <- quotes[orders, on = "t", roll = Inf]
cat(sprintf("%d %d %d\n",
    m$t, m$seen, m$ask), sep = "")
