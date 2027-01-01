bill <- function(px, q, fee = 1) {
  px * q + fee
}
a <- bill(10, 4)
b <- bill(q = 4, px = 10, fee = 0)
print(c(a, b))
