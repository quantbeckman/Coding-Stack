d <- data.frame(
  day = as.Date("2027-01-04") + 0:4,
  open = c(99, 100, 105, 101, 100),
  close = c(100, 102, 103, 100, 102)
)
n <- nrow(d)
signal <- c(FALSE, diff(d$close) > 0)
active <- c(FALSE, signal[-n])
gross <- d$close / d$open - 1
net <- ifelse(active, gross - 0.001, 0)
wealth <- 100 * cumprod(1 + net)
print(data.frame(d, signal, active, net, wealth))
stopifnot(identical(which(active), c(3L, 4L)))
