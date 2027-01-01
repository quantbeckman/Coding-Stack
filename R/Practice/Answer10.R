day <- c("M", "M", "M", "T", "W", "W")
fee <- c(8, 10, 12, 2, 3, 5)
without <- function(d) {
  mean(tapply(fee, day, mean)[setdiff(dates, d)])
}
dates <- unique(day)
out <- vapply(dates, without, numeric(1))
cat(sprintf("All %.2f\n", mean(fee)))
cat(sprintf("Drop %s %.2f\n", dates, out),
    sep = "")
