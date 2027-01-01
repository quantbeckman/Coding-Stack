s <- "2027-01-04 09:30:00"
a <- as.POSIXct(s, tz = "UTC")
b <- a + 90
gap <- difftime(b, a, units = "secs")
print(as.numeric(gap))
print(units(gap))
