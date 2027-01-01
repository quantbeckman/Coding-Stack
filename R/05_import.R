lines <- c("day,symbol,px",
           "2027-01-06,ALFA,99",
           "2027-01-04,ALFA,100",
           "2027-01-05,ALFA,102")
d <- read.csv(text = lines, na.strings = c("", "NA"))
d$day <- as.Date(d$day, format = "%Y-%m-%d")
stopifnot(!anyNA(d$day))
d <- d[order(d$day), ]
print(d)
print(d[2, "px"])
print(d[, "px", drop = FALSE])
