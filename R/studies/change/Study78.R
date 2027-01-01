print.lots <- function(x, ...) {
  cat(unclass(x) * 100, "shares\n")
  invisible(x)
}
x <- 3
print(x)
print(as.numeric(x))
