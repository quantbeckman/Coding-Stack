start <- as.Date("2028-01-01")
dates <- seq(start, by = "month", length.out = 4)
print(dates)
print(as.integer(diff(dates)))
