wealth <- c(100, 110, 88, 99, 112)
peak <- wealth[1]
dd <- numeric(length(wealth))
for (i in seq_along(wealth)) {
  if (wealth[i] > peak) {
    peak <- wealth[i]
  }
  dd[i] <- wealth[i] / peak - 1
}
fast <- wealth / cummax(wealth) - 1
stopifnot(isTRUE(all.equal(dd, fast)))
print(round(100 * dd, 2))
print(which.min(dd))
