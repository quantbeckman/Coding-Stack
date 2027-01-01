r <- c(0.10, -0.20, 0.125, 0.15)
w <- 100 * cumprod(c(1, 1 + r))
dd <- w / cummax(w) - 1
day <- as.Date("2027-01-04") + 0:4
file <- tempfile(pattern = "wealth_", tmpdir = getwd(),
                 fileext = ".pdf")
pdf(file, width = 7, height = 6)
par(mfrow = c(2, 1))
plot(day, w, type = "b", xlab = "", ylab = "Wealth")
plot(day, 100 * dd, type = "b", xlab = "Date",
     ylab = "Drawdown (%)", col = "navy")
abline(h = 0, lty = 2)
dev.off()
print(file)
