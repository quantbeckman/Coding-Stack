summary_px <- function(x, ...) {
  mean(x, ...)
}
p <- c(100, NA, 102)
out <- summary_px(p)
print(out)
