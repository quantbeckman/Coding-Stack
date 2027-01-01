series <- list(A = c(100, 102, 99), B = c(50, 51))
total <- function(x) tail(x, 1) / x[1] - 1
ans <- vapply(series, total, numeric(1))
print(round(100 * ans, 2))
changes <- lapply(series, function(x) diff(x))
print(changes)
print(series |> lengths() |> min())
print(names(series)[ans > 0])
