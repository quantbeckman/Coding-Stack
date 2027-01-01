stamp <- c("03/04/2027", "05/04/2027")
day <- as.Date(stamp, format = "%d/%m/%Y")
print(day)
print(as.numeric(diff(day)))
