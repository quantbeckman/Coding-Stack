days <- as.Date("2027-01-04") + c(0, 1, 2, 3)
cash <- c(-2, 3, -6, 4)
last_two <- zoo::rollapplyr(
  cash, 2, sum, fill = NA
)
recent <- days > max(days) - 2
cat("Rows", last_two, "\n")
cat("Known", sum(cash[recent]), "\n")
cat("Count", sum(recent), "\n")
