options(digits = 6)
inspect <- function() {
  old <- options(digits = 3)
  print(getOption("digits"))
  stop("end")
}
invisible(tryCatch(inspect(), error = identity))
print(getOption("digits"))
