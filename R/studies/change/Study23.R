order <- list(id = 1L, qty = 20, price = 100)
order$price <- NA_real_
print(names(order))
print(length(order))
print(order$price)
