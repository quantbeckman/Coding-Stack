r <- c(-0.2, 0.1, 0.05)
wealth <- cumprod(c(1, 1 + r))
peak <- cummax(wealth)
dd <- wealth / peak - 1
print(round(wealth, 3))
print(round(min(dd), 3))
