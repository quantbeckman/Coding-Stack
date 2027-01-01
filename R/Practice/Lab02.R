day <- as.Date("2027-01-04") + 0:3
fund <- zoo::zoo(c(100, 103, 102),
                 day[c(1, 3, 4)])
index <- zoo::zoo(c(200, 202, 206, 210), day)
pair <- merge(fund, index, all = FALSE)
p <- zoo::coredata(pair)
dates <- zoo::index(pair)
returns <- 100 * (p[-1, ] / p[-nrow(p), ] - 1)
cat(sprintf("%s %.2f %.2f\n",
    dates[-1], returns[, 1], returns[, 2]),
    sep = "")
