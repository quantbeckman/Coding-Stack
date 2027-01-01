run <- function(o, p, cost = 0.001) {
  n <- length(p)
  stopifnot(n >= 2, length(o) == n, all(is.finite(c(o, p))),
            all(o > 0), all(p > 0), length(cost) == 1,
            is.finite(cost), cost >= 0)
  active <- c(FALSE, FALSE, diff(p)[-length(diff(p))] > 0)
  ifelse(active, p / o - 1 - cost, 0)
}
o <- c(99, 100, 105, 101, 100)
p <- c(100, 102, 103, 100, 102)
net <- run(o, p)
stopifnot(identical(run(o[1:4], p[1:4]), net[1:4]))
stopifnot(all(run(o, rep(100, 5)) == 0))
stopifnot(isTRUE(all.equal(sum(run(o, p, 0) - net), 0.002)))
print(100 * prod(1 + net))
