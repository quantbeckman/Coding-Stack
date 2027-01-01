x <- c(1, 4, 2, 8)
out <- x |>
  head(2) |>
  sort(decreasing = TRUE) |>
  sum()
print(out)
