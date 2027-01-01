book <- new.env(parent = emptyenv())
book$q <- 12
other <- book
other$q <- 5
print(book$q)
print(other$q)
