gross <- c(5, -1, 4)
tickets <- c(2L, 0L, 2L)
net <- function(fee) {
  sum(gross - fee * tickets)
}
fees <- c(1.5, 2, 2.5)
totals <- vapply(fees, net, numeric(1))
cat(sprintf("%.2f %.2f\n", fees, totals),
    sep = "")
