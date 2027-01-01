d <- data.frame(
  x = c(1, 2, 3, 4),
  stress = c(0, 1, 0, 1)
)
m <- model.matrix(~ x + stress, data = d)
print(colnames(m), quote = FALSE)
print(ncol(m))
