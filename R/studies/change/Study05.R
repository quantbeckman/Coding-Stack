q <- -227
lot <- 100
whole <- q %/% lot
rest <- q %% lot
print(c(whole, rest))
print(whole * lot + rest)
