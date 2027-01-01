fills <- data.frame(
  id = c("X", "X", "X", "Y"),
  q = c(1, 1, 8, 4),
  px = c(20, 20, 25, 30)
)
bill <- fills |>
  dplyr::group_by(id) |>
  dplyr::summarise(
    shares = sum(q), cash = sum(q * px),
    .groups = "drop"
  )
cat(sprintf("%s %d %.2f\n",
    bill$id, bill$shares,
    bill$cash / bill$shares), sep = "")
