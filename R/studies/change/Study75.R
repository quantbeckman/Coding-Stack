make_fee <- function(bps) {
  rate <- bps / 10000
  function(cash) cash * rate
}
fee <- make_fee(8)
rate <- 1
print(fee(20000))
