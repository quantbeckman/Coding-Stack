flows <- c(5, -2, 8)
add <- function(balance, cash) balance + cash
out <- Reduce(add, flows, init = 100,
              accumulate = FALSE)
print(out)
print(length(out))
