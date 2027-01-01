read_px <- function(p) {
  if (p <= 0) stop("invalid price")
  p
}
out <- tryCatch(
  read_px(102),
  error = function(e) conditionMessage(e)
)
print(out)
