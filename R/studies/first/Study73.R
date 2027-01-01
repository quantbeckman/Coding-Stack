x <- c(1, 4, 2, 8)
out <- x |>
  sort(decreasing = TRUE) |>
  head(2) |>
  sum()
print(out)
