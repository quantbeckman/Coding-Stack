cash <- 0
fills <- c(20, 15, -5)
for (x in fills) {
  cash <- cash + abs(x)
}
print(cash)
