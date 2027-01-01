price <- c(50, 51, 52)
qty <- c(5L, 5L, 10L)
cash <- price * qty
print(cash)
print(sum(cash) / sum(qty))
print(weighted.mean(price, qty))
print(typeof(qty))
print(length(price))
