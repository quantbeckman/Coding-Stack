day <- as.Date("2027-01-04") + 0:3
x <- xts::xts(c(101, 99, 104, 98),
              order.by = day)
prev <- stats::lag(x, k = 2)
cat(sprintf("%s %d %d\n",
    zoo::index(x), as.numeric(x),
    as.numeric(prev)), sep = "")
