stamp <- c("2027-01-04 15:00:00",
           "2027-07-05 15:00:00")
t <- as.POSIXct(stamp, tz = "UTC")
view <- format(t, "%H:%M", tz = "UTC")
print(view)
print(as.numeric(t))
