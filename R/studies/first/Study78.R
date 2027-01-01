print.lots <- function(x, ...) {
  cat(unclass(x) * 100, "shares\n")
  invisible(x)
}
x <- structure(3, class = "lots")
print(x)
print(as.numeric(x))
