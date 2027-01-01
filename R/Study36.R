remaining <- 30
slice <- 10
count <- 0
while (remaining >= slice) {
  remaining <- remaining - slice
  count <- count + 1
}
print(c(count, remaining))
