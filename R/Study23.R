order <- list(id = 1L, qty = 20, price = 100)
order$price <- NULL
print(names(order))
print(length(order))
print(order$price)
