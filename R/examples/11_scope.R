make_net <- function(bps) {
  stopifnot(length(bps) == 1, is.finite(bps), bps >= 0)
  rate <- bps / 10000
  function(gross) gross - rate
}
fee <- 5
low <- make_net(fee)
fee <- 20
high <- make_net(fee)
r <- c(0.001, -0.003)
print(low(r))
print(high(r))
stopifnot(isTRUE(all.equal(low(r) - high(r), rep(0.0015, 2))))
